From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FR: Secret configuration in the immich service
Date: Mon, 30 Dec 2024 12:30:54 +0000
Message-ID: <369379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369379
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `services.immich.settings` can be used to configure Immich. However, this isn't great when it comes to secrets, namely:
- `settings.oauth.clientSecret`
- `settings.notifier.smtp.transport.password`

There's a request for secret envvar/file support in the Immich repo, and I've advocated for secret file support there, but it seems unlikely at this stage: https://github.com/immich-app/immich/discussions/14815#discussioncomment-11696220

I wonder if a similar approach could be taken as with Gitea, where you can set something like `clientSecretFile` and when used a template value is inserted and expanded at runtime as a `preStart` part of the service.

https://github.com/NixOS/nixpkgs/blob/da8fa31560cfcdba131b1ad35b7aa91a01d6e753/nixos/modules/services/misc/gitea.nix#L536-L598

What do the Immich module people think? @jvanbruegge @dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369379
