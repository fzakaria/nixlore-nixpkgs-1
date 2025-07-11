From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.reditorsupport.r: unbreak
Date: Fri, 11 Jul 2025 13:24:23 +0000
Message-ID: <424081.rc2200743441@nixpkgs.nixlore.dev>
In-Reply-To: <424081.rc2199779961@nixpkgs.nixlore.dev>
References: <424081@nixpkgs.nixlore.dev> <424081.rc2199779961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424081#discussion_r2200743441
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -4051,6 +4051,22 @@ let
>  
>        reditorsupport.r = callPackage ./reditorsupport.r { };
>  
> +      reditorsupport.r-syntax = buildVscodeMarketplaceExtension {

* For the `default.nix` stuff, please note that guideline is *not* being used, and quite frankly should just be removed. It appears that it is standard to you put the derivation in line (see the vast majority of other derivations in this file). If you really want me to move it to a separate file, I'm willing to do this, but I would also like to note that this is seemingly non-standard despite being part of the guidelines (the ones that do end up in their own files are the ones, like the original R extension, that require some non-trivial patching). Regardless, this is clearly not what is actually done in practice and I will be submitting a PR to fix these contributing guidelines to be in line with what people actually do.
* The missing/incorrect meta fields are my bad; I copied the derivation from the one directly underneath it and swapped the values with the ones relevant to this extension. I guess that extension just didn't do stuff correctly.
* The commit guidelines have clearly been updated since I last submitted an extension, as there was no requirement involving commit descriptions. 

Side note: In the future, I'd recommend phrasing things in a way that doesn't assume I haven't read the document. I *had* already read the document, just an older revision of it, and a while ago. Even just rephrasing it to "Please (re)read..." would be a better way of putting it that comes off as a little less aggressive. And unlike updates to the toplevel contribution guidelines (which also get a bit more attention), GitHub does not notify you when changes to READMEs in subdirectories have been made. That being said, you clearly looker at the review guidelines and determined that I had not satisfied several rules. In the future, it'd just be more helpful for you to list those rules. Thanks!
