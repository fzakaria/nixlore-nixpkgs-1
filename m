From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Fri, 24 Jan 2025 22:15:47 +0000
Message-ID: <376129.c2613490064@nixpkgs.nixlore.dev>
In-Reply-To: <376129@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#issuecomment-2613490064
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@osbm unfortunately, while this patch does let the tests run, it reveals further breaking changes down the line, including the removal of `torchtnt.utils.timer.py`'s`Timer.start` and `Timer.stop` functions,  with the only remaining alternative being the `@contextmanager`-annotated function `Timer.action`.

The usage of `Timer.start` and `Timer.stop` is complex enough (`tools/module_summary.py:210`) that I don't see how to replace the calls to `Timer.start` / `Timer.stop` with `Timer.action`, as `_register_hooks` makes use of [register_module_forward_pre_hook](https://pytorch.org/docs/stable/generated/torch.nn.modules.module.register_module_forward_pre_hook.html) to start and stop the timers.
```py
forward_elapsed_time_handles = _register_hooks(
    module,
    [
        (_forward_time_pre_hook(forward_timer_mapping), _HookType.FORWARD_PRE_HOOK), # call to Timer.start
        (
            _forward_time_hook(forward_timer_mapping, forward_elapsed_times_sec), # call to Timer.stop
            _HookType.FORWARD_HOOK,
        ),
    ],
)

...

for hook_handle in forward_elapsed_time_handles:
    hook_handle.remove()
```

At that point it would be better to wait for `torcheval` to be tagged with 0.0.7 on GitHub, and bump this package accordingly (which I would gladly do as maintainer).
[This PR](https://github.com/pytorch/torcheval/pull/173), which made it into the GitHub repository 10 days before `torcheval 0.0.7` was released on Pypi, removed `torchtnt` as a runtime dependency, which should make this easier.

Until then, I think I'll submit this package.
If you have a suitable codebase, could you import and call some functions of this package to see if things work as expected?
