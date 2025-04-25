From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] openimageio: 2.5.16.0 -> 3.0.5.0
Date: Fri, 25 Apr 2025 07:33:37 +0000
Message-ID: <401089.c2829605132@nixpkgs.nixlore.dev>
In-Reply-To: <401089@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089#issuecomment-2829605132
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador Thanks for your review! The tag itself wasn’t changed. However, a subtle mistake was made when I changed
`openimageio.overrideAttrs(finalAttrs: prevAttrs: { ... })` to `openimageio.overrideAttrs (finalAttrs: { ... })`. In this case, `finalAttrs` is actually bound to `prevAttrs`, which caused us to reference the wrong version. To avoid this, I’ve switched to using the `let ... in` pattern.
