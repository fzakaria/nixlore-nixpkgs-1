From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] renode: use buildDotnetModule
Date: Fri, 04 Jul 2025 14:56:10 +0000
Message-ID: <419116.rc2185576443@nixpkgs.nixlore.dev>
In-Reply-To: <419116.patch.0421dbf59479@nixpkgs.nixlore.dev>
References: <419116@nixpkgs.nixlore.dev> <419116.patch.0421dbf59479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419116#discussion_r2185576443
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
> @@ -1,38 +1,109 @@
> [...]
> +        </ItemGroup>
> +      </Project>
> +    EOF
> +
> +    patchShebangs build.sh tools/
> +
> +    sed -i 's/AssemblyVersion("%VERSION%.*")/AssemblyVersion("1.0.0.0")/g' src/Renode/Properties/AssemblyInfo.template
> +    sed -i 's/AssemblyVersion("1.0.*")/AssemblyVersion("1.0.0.0")/g' lib/AntShell/AntShell/Properties/AssemblyInfo.cs lib/CxxDemangler/CxxDemangler/Properties/AssemblyInfo.cs #to fix determinism build error

If we don't do this replacement, what determinism do we ever have? The question is that we need to include some version number in the file, but of course, we can do that in a deterministic way.
