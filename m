From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sat, 02 Dec 2023 22:38:52 +0000
Message-ID: <271731.c1837270841@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837270841
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strongly disagree. You cannot mount a partition (partlabel), only a filesystem (label). So the natural meaning of `.label` should be the FS label. Your suggestion is the far more surprising behaviour.

If you want to use partlabel, you'd have to extend the `fileSystems` submodule.
