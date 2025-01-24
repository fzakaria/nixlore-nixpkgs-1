From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rerun: support `web_viewer` and `nasm` feature
Date: Fri, 24 Jan 2025 09:54:00 +0000
Message-ID: <373461.c2612109708@nixpkgs.nixlore.dev>
In-Reply-To: <373461@nixpkgs.nixlore.dev>
References: <373461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373461#issuecomment-2612109708
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> isn't overriding preBuild good enough

In principle yes, but it's a big hammer and doesn't play well with e.g. multiple overlays. If we introduced a parameter like `buildWebViewerFeatures` the required change would be more local.

But honestly, I'm only concerned about this because I might want to override `analytics` which, I think, was otherwise disabled in this derivation before

> I'm not familiar with nixpkgs ci, how can I reproduce that locally? And observe in github?

To reiterate, you didn't introduce this failure, it's already in `nixos-unstable`.
But you reproduce it by building `python3Packages.rerun-sdk`.
On github you can wait for the `rerun, ... on x86_64linux` "check" to go red, click "Details" and find a link to gisted logs:

![image](https://github.com/user-attachments/assets/6220fa16-9460-4c86-83dc-3845e9c60cbb)
