From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] Should be `changelog` be a static, non-parameterized link?
Date: Thu, 29 Aug 2024 05:13:02 +0000
Message-ID: <336454.c2316730298@nixpkgs.nixlore.dev>
In-Reply-To: <336454@nixpkgs.nixlore.dev>
References: <336454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336454#issuecomment-2316730298
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`finalAttrs` seems fine to me, and better than `rec`? Though realistically many things can break when overriding attributes and I consider it a bit of an “if you break, you get to keep both pieces” type of situation. But it seems like it should get strictly more cases correct to me.

I don’t really have an opinion about the releases URL. I think the main benefit – if there is one – is to be able to see what changed when a package updates. As a user I would probably get more benefit from the version‐specific release page. (But as I said, this whole bikeshed feels pretty pointless if we have no evidence that the changelogs are actually in any way useful to anyone. If we can figure out where – if anywhere – they are exposed, and how – if at all – people use them, then it might make sense to set policy based on what works best with those?)

This just feels like another vector for https://github.com/NixOS/nixpkgs/pull/336200 that isn’t worth slapping the “tracking issue” label on at this point. The unstable versions problem is unfortunate, but `src.rev` solves it for the case of in‐repository changelogs, and for GitHub releases it’s impossible to construct an accurate changelog link for unstable releases anyway (by definition, there will be changes not yet listed there).
