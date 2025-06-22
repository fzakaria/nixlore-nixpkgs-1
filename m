From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Sun, 22 Jun 2025 09:29:28 +0000
Message-ID: <417792.rc2160278236@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2160243977@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2160243977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2160278236
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ioq3-shareware/package.nix b/pkgs/by-name/io/ioq3-shareware/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  assets = runCommand "ioq3-assets" { } ''
> +    mkdir -p $out/share/ioquake3
> +    tail +356 ${apoint} | tar -zx baseq3
> +    tail +165 ${demo} | tar -zx -C baseq3 --strip-components=1 demoq3/pak0.pk3
> +    mv baseq3 $out/share/ioquake3/baseq3
> +  '';
> +in
> +ioquake3.overrideAttrs (old: {

I kinda like the overrideAttrs pattern. It was like this for a while with `godot` `godot-headless` `godot-server`, etc, and I didn't see any obvious issues with the pattern. 

Either way, I don't think I want to do that work that you suggested because I don't fully understand the suggestion, and haven't seen the pattern you're talking about before. If this PR is not desirable I can just make a flake instead. I might do the work if you can link to an example PR that shows the pattern you're talking about, otherwise I'm having to do too much work to understand what you mean.
