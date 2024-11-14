From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Internal compiler error (Segmentation fault) in GCC when building z3, qtwebengine
Date: Thu, 14 Nov 2024 16:39:05 +0000
Message-ID: <355935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355935
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Build fails
```
during GIMPLE pass: local-fnsummary
In file included from gen/third_party/blink/renderer/core/inspector/inspector_jumbo_5.cc:18:
./../../3rdparty/chromium/third_party/blink/renderer/core/inspector/inspector_task_runner.cc: In function 'int snprintf(char*, size_t, const char*, ...)':
./../../3rdparty/chromium/third_party/blink/renderer/core/inspector/inspector_task_runner.cc:81:1: internal compiler error: Segmentation fault
   81 | }  // namespace blink
      | ^
0x1d35627 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x1d36547 internal_error(char const*, ...)
        ???:0
0xe588df crash_signal(int)
        ???:0
0xc16b35 fast_call_summary<ipa_call_summary*, va_heap>::get_create(cgraph_edge*)
        ???:0
0xc118e8 analyze_function_body(cgraph_node*, bool)
        ???:0
0xc14d1a compute_fn_summary(cgraph_node*, bool)
        ???:0
0xc15339 (anonymous namespace)::pass_local_fn_summary::execute(function*)
        ???:0
Please submit a full bug report, with preprocessed source (by using -freport-bug).
Please include the complete backtrace with any bug report.
See <https://gcc.gnu.org/bugs/> for instructions.
```
See https://github.com/NixOS/nixpkgs/pull/327052#pullrequestreview-2430112333 for another failure.

## Steps To Reproduce

1. Build qtwebengine (or z3 from above)

## Expected behavior

No internal compiler error

## Additional context

I couldn't find anything about this upstream. Then again, Bugzilla is somewhat painful to search...

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.05 (Uakari), 24.05.20241109.fd66cd1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-21.05-21.05.1268.21b696caf39"`
 - channels(arne): `"nixos-21.05-21.05.1268.21b696caf39"`
 - nixpkgs: `/home/<me>/nixpkgs`

## Notify maintainers

gcc team: @synthetica9 @vcunat @ericson2314

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355935
