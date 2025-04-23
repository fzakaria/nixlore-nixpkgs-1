From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: fix nixpkgs-manual not being built under `index.html`
Date: Wed, 23 Apr 2025 12:04:29 +0000
Message-ID: <400816.c2824062182@nixpkgs.nixlore.dev>
In-Reply-To: <400816@nixpkgs.nixlore.dev>
References: <400816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400816#issuecomment-2824062182
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking at the blames for [doc/doc-support/package.nix](https://github.com/NixOS/nixpkgs/blob/master/doc/doc-support/package.nix), I think I understand it more now. 

[This is where it originally was](https://github.com/NixOS/nixpkgs/commit/4252286f210a6c3b2310e6736eb1ef59917c9c89), and actually used `common.indexPath` for the move location. What should have been done from the beginning is generate the documentation directly under `common.indexPath` instead of moving the file, as that would take care of the anchor links. In essence, the manual would never work if one were to move the html file as that will break the anchors.

It was then hard coded in, in this [specific commit](https://github.com/NixOS/nixpkgs/commit/b846df0a2e241fb0b6e0e987af977f1238520574).

@philiptaron any reason why you decided to rename the manual html file? I'm trying to understand the motivation behind it.
