From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: implement a way to override a property based on its previous value
Date: Tue, 06 Feb 2024 15:13:36 +0000
Message-ID: <286578.c1930011431@nixpkgs.nixlore.dev>
In-Reply-To: <286578@nixpkgs.nixlore.dev>
References: <286578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286578#issuecomment-1930011431
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that we should have this. Encoding logic into priority numbers is ultimately just not an easy to understand concept, and it is not declarative. I've closed my own PR for this reason.

> neither of those previously suggested approaches work with priorities. Instead, the one @roberth suggested transforms a default value

Did you try it? I'm pretty sure it uses the next priority in line; not just `mkDefault` priority or something like that. I might have used "default" as a shortcut in an explanation.

Not to give you false hope, but in general I would recommend to split out refactorings from the actual change, into separate commits, because there's a lot going on in the diff that's not essential.
