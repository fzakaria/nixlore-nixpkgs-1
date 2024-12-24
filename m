From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dnspy: init at 6.5.1
Date: Tue, 24 Dec 2024 00:41:08 +0000
Message-ID: <348390.rc1896235684@nixpkgs.nixlore.dev>
In-Reply-To: <348390.rc1896193135@nixpkgs.nixlore.dev>
References: <348390@nixpkgs.nixlore.dev> <348390.rc1896193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348390#discussion_r1896235684
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dn/dnspy/package.nix b/pkgs/by-name/dn/dnspy/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +        "Extensions/dnSpy.AsmEditor/dnSpy.AsmEditor.csproj"
> +        "Extensions/dnSpy.BamlDecompiler/dnSpy.BamlDecompiler.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger/dnSpy.Debugger.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet/dnSpy.Debugger.DotNet.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet.CorDebug/dnSpy.Debugger.DotNet.CorDebug.csproj"
> +        "Extensions/dnSpy.Debugger/dnSpy.Debugger.DotNet.Mono/dnSpy.Debugger.DotNet.Mono.csproj"
> +        "Extensions/dnSpy.Scripting.Roslyn/dnSpy.Scripting.Roslyn.csproj"
> +      ];

Yes, sadly. They are "extensions" (but in practice are required) which hackily change the output path to build into the main project output: https://github.com/dnSpyEx/dnSpy/blob/94253980f5abcb74f4d5207066fad4d687563460/Extensions/dnSpy.Debugger/dnSpy.Debugger/dnSpy.Debugger.csproj#L13.
I'm planning to PR upstream a single `Microsoft.Build.Traversal` sdk `.proj` project which builds all of these at some point.
