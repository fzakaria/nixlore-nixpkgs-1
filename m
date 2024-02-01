From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: update environment helpers in dockerTools docs, add fakeNss section
Date: Thu, 01 Feb 2024 09:18:25 +0000
Message-ID: <285223.rc1474086528@nixpkgs.nixlore.dev>
In-Reply-To: <285223.rc1472587839@nixpkgs.nixlore.dev>
References: <285223@nixpkgs.nixlore.dev> <285223.rc1472587839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285223#discussion_r1474086528
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/images/dockertools.section.md b/doc/build-helpers/images/dockertools.section.md
> @@ -902,102 +902,192 @@ The `name` argument is the name of the derivation output, which defaults to `fro
> [...]
> +  name = "env-helpers";
> +  tag = "latest";
>  
> -  fakeRootCommands = ''
> -    ${pkgs.dockerTools.shadowSetup}
> -  '';
> -  enableFakechroot = true;
> +  contents = [

Can you elaborate on this? I'm a bit confused, because there are a couple things going on in my mind:
- `buildImage` uses `copyToRoot` and has `contents` as deprecated, but this example uses `buildLayeredImage` which only provides `contents` for putting stuff into the image. Did you make this comment with this in mind already?
- If you did, I wasn't aware of any scenarios where `contents` in `buildLayeredImage` would cause issues due to implicit behaviour. Can you give me some pointers to learn more about this? This seems like something we definitely want to have documented in the manual, but currently this is not mentioned at all.
