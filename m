From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireshark-qt fails to build from source
Date: Mon, 18 Mar 2024 16:53:22 +0000
Message-ID: <296804.c2004444830@nixpkgs.nixlore.dev>
In-Reply-To: <296804@nixpkgs.nixlore.dev>
References: <296804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296804#issuecomment-2004444830
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's because of (impure) git archive substitutions: https://github.com/wireshark/wireshark/blob/bf0886019de2cef8cd3e453de9606cbaa4471d3e/tools/make-version.py#L39-L48.

I guess there's little sense in updating the source hash then, because it can change at any time?

Related issue being discussed in Nix (although this is about the nixpkgs fetcher): https://github.com/NixOS/nix/issues/5313#issuecomment-1780650439
