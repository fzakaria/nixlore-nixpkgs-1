From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] openvscode-server: 1.88.1 -> 1.99.3
Date: Wed, 21 May 2025 10:41:07 +0000
Message-ID: <383648.c2897474754@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648#issuecomment-2897474754
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, to add to my report, I am getting this for extensions that need updates. Not sure if it's an upsteam issue, issue with OpenVSX, or something to do with the packaging here in this PR:
> 
> > Cannot install 'vscode-nushell-lang' extension because OpenVSCode Server cannot verify the extension signature
> > Signature verification was not executed.

I've done some digging on this as well:
@colemickens can you see in the console an error `Could not load vsce-sign module Cannot find package '@vscode/vsce-sign' imported from`?

It seems like [@vscode/vsce-sign is purposefully excluded](https://github.com/gitpod-io/openvscode-server/blob/03f8d2116fe8ad9fa796c808252afb784bb939aa/build/.moduleignore#L81-L85) from the build, because it's microsoft-proprietary.

[There seem to has been some effort to fix](https://github.com/eclipse/openvsx/issues/922#issuecomment-2135073723), but [the associated PR](https://github.com/gitpod-io/openvscode-server/pull/497) seems to not have made it to the main branch for some reason. Further investigation required. We could disable extension signature verification, but maybe we can also get it fixed properly?
