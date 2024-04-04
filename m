From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upsun: init at 5.0.12
Date: Thu, 04 Apr 2024 09:57:08 +0000
Message-ID: <299451.rc1551368836@nixpkgs.nixlore.dev>
In-Reply-To: <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
References: <299451@nixpkgs.nixlore.dev> <299451.patch.6805bd7bb0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299451#discussion_r1551368836
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upsun/package.nix b/pkgs/by-name/up/upsun/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/platformsh/cli";
> +    description = "The unified tool for managing your Upsun services from the command line.";
> +    maintainers = with maintainers; [ spk ];
> +    license = lib.licenses.mit;
> +    platforms = with platforms; unix;

This is not correct as you've only included `x86-64_linux` binary. But upstream also ships prebuilt binaries targeting other platforms. I can find some examples for you to deal with this situation:

https://github.com/NixOS/nixpkgs/blob/d5da6daf9abae2ac283bfd5d791f380744180634/pkgs/games/osu-lazer/bin.nix (This is recommended in my opinion)

https://github.com/NixOS/nixpkgs/blob/23ff7d9dc4f3d553939e7bfe0d2667198f993536/pkgs/misc/urbit/default.nix

You don't have to include darwin binaries if you aren't sure. In this case it should be `platforms.linux`. Or if you include them, it would be `platforms.linux ++ platforms.darwin`.
