From: "listx" <listx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: unbreak darwin
Date: Sat, 29 Mar 2025 00:25:06 +0000
Message-ID: <356389.c2762927103@nixpkgs.nixlore.dev>
In-Reply-To: <356389@nixpkgs.nixlore.dev>
References: <356389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356389#issuecomment-2762927103
X-GitHub-Login: listx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this did fix the build, the application itself is not functional. Crashes on startup:
> 
> ```
> (rnote:96680): Gdk-ERROR **: 10:16:13.557: Resource path /com/github/flxzt/rnote/icons/scalable/actions/cursor-dot-medium.svg is not a valid image: Unrecognized image file format
> ```

I got the same error trying to start this up today on my M1 laptop. FWIW I googled this and found https://github.com/flxzt/rnote/issues/41#issuecomment-1437955791. Looks like somehow `librsvg` is involved --- I assume we need to add it as a build input?
