From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-modules: build failure
Date: Sun, 09 Feb 2025 10:37:58 +0000
Message-ID: <380366.c2646169311@nixpkgs.nixlore.dev>
In-Reply-To: <380366@nixpkgs.nixlore.dev>
References: <380366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380366#issuecomment-2646169311
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The symlink causing the failure is created by yarn for the `streaming` workspace. I'm not quite sure why that is, the root workspace doesn't depend on `streaming` directly.

But even if its intended by upstream in some way the link would be useless in our build, it can be removed safely. A fix could look like this

```nix
services.mastodon.package = pkgs.mastodon.overrideAttrs (old: {
  mastodonModules = old.mastodonModules.overrideAttrs (old: {
    # FIXME: Remove once fixed in nixpkgs. See https://github.com/NixOS/nixpkgs/issues/380366
    postBuild = ''
      # Remove workspace "package" as it contains broken symlinks
      rm -r ~/node_modules/@mastodon
    '';
  });
});
```

Ideally we could just tell yarn to not create the link though
