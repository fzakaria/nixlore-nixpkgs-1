From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loupe: not reproducible
Date: Mon, 25 Dec 2023 03:28:03 +0000
Message-ID: <276442.c1868698744@nixpkgs.nixlore.dev>
In-Reply-To: <276442@nixpkgs.nixlore.dev>
References: <276442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276442#issuecomment-1868698744
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a GTK expert by any means, but the differences seem to be in a section of embedded resource files. The mostly likely culprits are non-deterministic [generation of that data][1], or something non-deterministic in the [registration of that data.][2]

[1]:https://gitlab.gnome.org/GNOME/loupe/-/blob/3ed3b264505fa64619f9b4b841332a8bcfab477d/src/main.rs#L69-70
[2]:https://gitlab.gnome.org/GNOME/loupe/-/blob/3ed3b264505fa64619f9b4b841332a8bcfab477d/src/main.rs#L86-88
