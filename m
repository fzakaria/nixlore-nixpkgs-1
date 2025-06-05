From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 7.1.8 -> 7.1.10
Date: Thu, 05 Jun 2025 11:36:40 +0000
Message-ID: <414106.c2943833497@nixpkgs.nixlore.dev>
In-Reply-To: <414106@nixpkgs.nixlore.dev>
References: <414106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414106#issuecomment-2943833497
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could it be because I also have virtualisation.libvirtd.enable = true;? Are these two options supposed to be mutually exclusive?
> 
> Yes, this doesn't seem like a good combination. If KVM is loaded before the vbox kmods, I don't expect them to work.

Would it be best to throw an error or report a warning on evaluation if those two options are enabled? Or do we leave it as-is? Either way, it's outside of the scope of this PR...

EDIT: I guess not, because people can still run `rmmod` to unload the KVM kmods and load the VBox kmods afterwards...
