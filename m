From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: implement autoPatchcilHook
Date: Mon, 20 Jan 2025 00:46:50 +0000
Message-ID: <373107.rc1921676160@nixpkgs.nixlore.dev>
In-Reply-To: <373107.rc1921661185@nixpkgs.nixlore.dev>
References: <373107@nixpkgs.nixlore.dev> <373107.rc1921661185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373107#discussion_r1921676160
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/autopatchcil.section.md b/doc/hooks/autopatchcil.section.md
> @@ -0,0 +1,17 @@
> +# autoPatchcilHook {#setup-hook-autopatchcilhook}
> +
> +This is a special setup hook which helps in packaging .NET assemblies/programs in that it automatically tries to find missing shared library dependencies of .NET assemblies based on the given `buildInputs` and `nativeBuildInputs`.
> +
> +As the hook needs information for the host where the package will be ran on, there's a required environment variable called `autoPatchcilRuntimeId` which should be filled in with the RID (Runtime Identifier) of the machine where the output will be run on. If you're using `buildDotnetModule`, this will be automatically set to `if runtimeId != null then runtimeId else systemToDotnetRid stdenvNoCC.hostPlatform.system` for you if not provided.

It'd require duplicating the `systemToDotnetRid` in bash. Since it'll most likely be used with buildDotnetModule I didn't see a need to have it be set in the bash side automagically.

And since users will most likely need to ignore a few PInvoke calls, it's not like this will be as simple to use as `autoPatchcilHook` so setup will be required anyways. I was also unsure if setting it like that was a good idea considering cross-compilation.
