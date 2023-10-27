From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-path: Deprecate `environment.defaultPackages` option
Date: Fri, 27 Oct 2023 07:19:48 +0000
Message-ID: <263295.c1782422551@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295#issuecomment-1782422551
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You'd be responsible for others' data loss because their backup script stopped working, as `rsync` disappeared.

Assuming they don't have any notification in place, and that nothing else installs `rsync`. But I agree, this is a concern. I still think it's really bad to install several effectively random and rarely used packages on every single NixOS instance.

> We can't silently remove packages, and I don't think doing it loudly (whatever that is) is worth the annoyance for something as minor as this.

I wouldn't consider wasting however many cycles and bytes are needed for these packages millions or billions of times over "minor".

> `defaultPackages`' purpose iirc is exactly to be able to opt out of these packages without breaking existing configurations.

The "opt out" is the problem here. I haven't seen any reason that any of these should be default, any more than Firefox, netcat, jq, or any of the thousands of available programs. And it's not exactly obvious to a beginner why this is necessary or how to do it.
