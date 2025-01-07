From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umu-launcher[-unwrapped]: init at 1.1.4
Date: Tue, 07 Jan 2025 20:11:20 +0000
Message-ID: <369259.c2576138145@nixpkgs.nixlore.dev>
In-Reply-To: <369259@nixpkgs.nixlore.dev>
References: <369259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369259#issuecomment-2576138145
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Huh? You should be able to resolve your own reviews.

From [Resolving conversations](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/reviewing-changes-in-pull-requests/commenting-on-a-pull-request#resolving-conversations):
> You can resolve a conversation in a pull request if you opened the pull request or if you have write access to the repository where the pull request was opened.

> Well in that case, do you want to add anything else or can I resolve them?

Most of my threads were more discussion than feedback. If you feel that they are resolved, then feel free to mark as such.

---

> the flake is always gonna be more up to date so there is value in that
> can you list the improvements so I can make the flake better like I'm trying to make things better here so cooporate

I agree it'd be nice if the flake and nixpkgs were kept in sync. This will likely need breaking changes though.

One way that could be done would be to have the flake base itself on the nixpkgs impl, simply overriding `src` to point to the upstream repo. E.g:

```nix
# flake outputs
{
  overlays.default = final: prev: {
    umu-launcher-unwrapped = prev.umu-launcher-unwrapped.overrideAttrs (old: {
      # TODO: would be nice to filter out irrelevant dirs,
      # to avoid them invalidating build caches
      # e.g. using filesets
      src = ../../.;

      # TODO: version should also be something sensible
      version = "?";
    });
  };
}
```

One way to avoid that being an _invisibly_ breaking change, would be to add a new `flake.nix` to the root of the upstream repo.

By keeping the old flake at its existing location (with a warning), users would have time to migrate to the new flake at the new location.

That way a) end-users don't need `?dir=packaging/nix` and b) the old flake can be left as-is for a period of migration.
