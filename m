From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.39.10 -> 1.39.11
Date: Sat, 23 Dec 2023 13:25:04 +0000
Message-ID: <275597.rc1435602603@nixpkgs.nixlore.dev>
In-Reply-To: <275597.rc1435590347@nixpkgs.nixlore.dev>
References: <275597@nixpkgs.nixlore.dev> <275597.rc1435590347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275597#discussion_r1435602603
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -62,7 +62,7 @@ let finalPackage = buildDotnetModule rec {
>            send_error "timeout!\n"
>            exit 1
>          }
> -        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_6_0.version}"
> +        expect ".NET Core SDK ${if sdk ? version then sdk.version else sdk_8_0.version}"

`if sdk ? version then sdk.version else sdk_8_0.version` = `sdk.version or sdk_8_0.version` = the sdk's attribute "version" if (sdk is an attrset and) it exists, otherwise sdk_8_0's attribute version
