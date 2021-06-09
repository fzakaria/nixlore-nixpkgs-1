From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generate documentation for language specific libraries in nixpkgs manual
Date: Wed, 09 Jun 2021 14:35:17 +0000
Message-ID: <126375.c857749864@nixpkgs.nixlore.dev>
In-Reply-To: <126375@nixpkgs.nixlore.dev>
References: <126375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126375#issuecomment-857749864
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are pretty close to removing Docbook from the Nixpkgs manual.
1. We need to convert attrsets and asserts sections to be automatically generated (I'm currently working on this)
2. We need to update nixdoc to output Markdown
3. We need to choose a Markdown renderer and use it. Hoping to use mmdoc here, since I've been developing it for the NixOS manual and I think it is at least acceptable right now.

The point about not being able to include sections will probably be moot when we make these changes. In mmdoc, there isn't any section nesting, you just change the order of links in the table of contents to control the order sections appear in the manual. So for example, we can have all the generated docs in one place, but have them show up as under their respective manual sections.

Last I remember, the Haskell Docs were on a completely separate website anyway. (Hopefully they can be reintegrated later.)
