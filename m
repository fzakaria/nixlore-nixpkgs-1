From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: Small cleanups and service capability changes
Date: Wed, 22 May 2024 00:54:30 +0000
Message-ID: <306457.c2123681417@nixpkgs.nixlore.dev>
In-Reply-To: <306457@nixpkgs.nixlore.dev>
References: <306457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306457#issuecomment-2123681417
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit unfortunate the CAP discussion/suggestion has been marked as resolved in the meantime.

From what I can tell the majority of Forgejo maintainers leaned towards something like `allowBindPrivilegedPort` (defaulting to `false`) in the end.

I get that it was my suggestion to make it unconditional in the first place.
But I changed my mind in https://github.com/NixOS/nixpkgs/pull/306457#discussion_r1594155106, voicing my support for such option (suggesting the inferior name `allowPortBindBelow1024`).

We could even backport that variant to `24.05` whenever this PR is ready and merged, long after the branch-off tomorrow, since it wouldn't be a breaking change.

Or, slightly more controversial, we could continue to not provide an option for this at all.

While we do not have concrete guidelines for this in nixpkgs, most folks I speak with expect users of unusual, edge-case-y and advanced configurations to be comfortable doing such override in question themselves via `systemd.services.<name>`.
```nix
{ lib, ... }: {
  systemd.services.forgejo.serviceConfig = {
    AmbientCapabilities = lib.mkForce [ "CAP_NET_BIND_SERVICE" ];
    CapabilityBoundingSet = lib.mkForce [ "CAP_NET_BIND_SERVICE" ];
    PrivateUsers = lib.mkForce false;
  };
}
```
---

What if we, as suggested somewhere in one of the many collapsed comments, split the CAP thingy from this PR as it currently stands.

That way, this whole CAP discussion does not hinder the uncontroversial changes from getting merged.

Specifically, the `services.openssh` conditional bug fix (#306205):
```diff
-    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.START_SSH_SERVER or false) "GIT_PROTOCOL";
+    services.openssh.settings.AcceptEnv = mkIf (!cfg.settings.server.START_SSH_SERVER or false) "GIT_PROTOCOL";
```
@pyrox0 getting added as maintainer and the `GITEA_` -> `FORGEJO_` thingy (noop).

PS: I genuinely haven't thought about port forwarding on the machine itself (what @bendlas suggested). I genuinely like that approach. Might copy that for my stuff.
