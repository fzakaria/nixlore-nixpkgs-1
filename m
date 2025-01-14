From: "igo95862" <igo95862@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bubblejail: init at 0.9.4.1
Date: Tue, 14 Jan 2025 19:20:07 +0000
Message-ID: <373790.c2590922850@nixpkgs.nixlore.dev>
In-Reply-To: <373790@nixpkgs.nixlore.dev>
References: <373790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373790#issuecomment-2590922850
X-GitHub-Login: igo95862
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also it seems like `--prefix` meson option is not being passed so it installs Python modules to the `/usr/local/lib/bubblejail/python-packages`.

There is a bit of a hack right now in there modules are installed. Because bubblejail is packaged on AUR it does not get rebuilt when there is a Python version upgrade. This means the `site-packages` folder it originally installed in would no longer be used once Python is upgraded. So I made it use a `{prefix}/lib/bubblejail/python-packages` folder using meson default arguments. This unfortunately means there is very little control where bubblejail's modules are installed. If you want to install in to the `site-packages` I recommend patching out theses lines that set the default arguments:

https://github.com/igo95862/bubblejail/blob/047d1b8108016e3846aafea92671f0f881845126/meson.build#L6-L9
