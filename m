From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: 1.26.0 -> 1.31.0, use upstream wrapper
Date: Mon, 22 Jan 2024 22:11:40 +0000
Message-ID: <279285.c1904915259@nixpkgs.nixlore.dev>
In-Reply-To: <279285@nixpkgs.nixlore.dev>
References: <279285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279285#issuecomment-1904915259
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some reconsideration, I agree that keeping the `jdk` argument is the best choice here, especially since the lsp provides lsp settings for configuring the java runtime used separately too. I think the main thing to note is that for those using this package, they shouldn't need to override the `jdk` argument, as you can develop on a different version of java than the one the lsp uses to run itself, I believe, see the [nvim plugin's docs](https://github.com/mfussenegger/nvim-jdtls#java-xy-language-features-are-not-available). (I'm not sure if this has always been the case, but perhaps we should recommend not overriding `jdk` for most cases?)

I'll push those changes + release note!
