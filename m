From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_3: add knownVulnerabilities
Date: Mon, 07 Jul 2025 22:47:36 +0000
Message-ID: <420974.rc2191130563@nixpkgs.nixlore.dev>
In-Reply-To: <420974.patch.16660826dac6@nixpkgs.nixlore.dev>
References: <420974@nixpkgs.nixlore.dev> <420974.patch.16660826dac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420974#discussion_r2191130563
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -159,6 +159,15 @@ lib.makeExtensible (
>              patch-monitorfdhup
>            ];
>            self_attribute_name = "nix_2_3";
> +          knownVulnerabilities = [
> +            "CVE-2024-38531"
> +            "CVE-2024-47174"
> +            "CVE-2025-46415"
> +            "CVE-2025-46416"

From my understanding, also later versions of `nix` are vulnerable to CVE-2025-46416 since abstract unix sockets can be created in the main network namespace. So we should add it to `knownVulnerabilities` for the other packages in `nixVersions` for consistency?!
