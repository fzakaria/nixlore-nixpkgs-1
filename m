From: "jameschubbuck" <jameschubbuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] muvm: init from krun as 0.2.0
Date: Wed, 19 Feb 2025 15:12:53 +0000
Message-ID: <347792.c2668945220@nixpkgs.nixlore.dev>
In-Reply-To: <347792@nixpkgs.nixlore.dev>
References: <347792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347792#issuecomment-2668945220
X-GitHub-Login: jameschubbuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Liamolucko, thanks for your response. 

> Did you try using Asahi's fork of virglrenderer like I suggested?

I just tried this, and it did have an effect! Unfortunately, it was just causing the same error to occur much faster than without it. 

> I've been able to get GUI programs working

I haven't been able to so far, and it even seems that, in whatever cursed setup I have created, muvm doesn't even get as far as processing its arguments. Both `muvm wine` and `muvm foo` result in the same OS error 2 (file not found). Perhaps this is because I am using `pkgs.callPackage` to add muvm to my configuration? I tried reconciling the aforementioned PR in a fork of muvm (v0.3.1), which did build fine, but still had the same error. It's also worth nothing that paths.patch.in didn't apply to this version. 

From my understanding, it seems that muvm is trying to access paths which don't exist on NixOS.  From our end, wouldn't it be easier just to make some symlinks ourselves to accommodate for where muvm expects to find drivers?
