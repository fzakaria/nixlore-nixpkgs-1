From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soteria: init at 0.1.0
Date: Thu, 05 Sep 2024 05:24:40 +0000
Message-ID: <330682.rc1744820528@nixpkgs.nixlore.dev>
In-Reply-To: <330682.rc1694347334@nixpkgs.nixlore.dev>
References: <330682@nixpkgs.nixlore.dev> <330682.rc1694347334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330682#discussion_r1744820528
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/soteria/package.nix b/pkgs/by-name/so/soteria/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # From upstream packaging:
> +  #  Takes advantage of nixpkgs manually editing PACKAGE_PREFIX by grabbing it from
> +  #  the binary itself.
> +  #  https://github.com/NixOS/nixpkgs/blob/9b5328b7f761a7bbdc0e332ac4cf076a3eedb89b/pkgs/development/libraries/polkit/default.nix#L142
> +  #  https://github.com/polkit-org/polkit/blob/d89c3604e2a86f4904566896c89e1e6b037a6f50/src/polkitagent/polkitagentsession.c#L599
> +  preBuild = ''
> +    export POLKIT_AGENT_HELPER_PATH="$(strings ${polkit.out}/lib/libpolkit-agent-1.so | grep "polkit-agent-helper-1")"

If polkit is enabled, yes. But I'd avoid an impure path here.
