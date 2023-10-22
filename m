From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Move xorg packages to own files
Date: Sun, 22 Oct 2023 07:28:25 +0000
Message-ID: <262669.c1774019525@nixpkgs.nixlore.dev>
In-Reply-To: <262669@nixpkgs.nixlore.dev>
References: <262669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262669#issuecomment-1774019525
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once the current generated files seem OK I'll either manually move the buildInputs and such or script it somehow,

Maybe with https://github.com/BrianHicks/tree-grepper

EDIT: It'll be faster to just do it manually than to re-learn tree-sitter (though if the whole script was written in rust then it would have been easier using the rust tree-sitter crate)

Here's how to get one of the attrs but the result would have to be edited further
```
(
(with_expression
	(attrset_expression
		(binding_set
			(binding attrpath: _ @a expression: _ @e)
		)
	)
)
(#eq? @a "appres")
)
```
