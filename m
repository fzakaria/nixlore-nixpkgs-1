From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Mon, 14 Apr 2025 12:48:27 +0000
Message-ID: <390039.rc2042071188@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2041554856@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2041554856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2042071188
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +      SmartSynchronize is a dual-pane, keyboard-centric, multi-platform file manager.
> +      It also is known for its file compare, directory compare and file merge.
> +      SmartSynchronize is free to use for active Open Source developers and users from academic institutions.
> +    '';
> +    homepage = "https://www.syntevo.com/smartsynchronize/";
> +    changelog = "https://www.syntevo.com/smartsynchronize/changelog-${lib.versions.majorMinor finalAttrs.version}.txt";
> +    license = lib.licenses.unfree;
> +    mainProgram = "$out/bin/smartsynchronize";

Yes, see: https://github.com/NixOS/nixpkgs/blob/7208a8355b30f50ab926a91d127d5f59d556406e/lib/meta.nix#L432-L444 `pname` is only used for the error message, not to actually get the exe.

Edit: Actually, the `lib.getName x` will probably do that, you are right. But clearly it is deprecated and should **not** be relied on.
