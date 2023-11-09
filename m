From: "tu-maurice" <tu-maurice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prayer: use html-tidy 5.6
Date: Thu, 09 Nov 2023 21:03:42 +0000
Message-ID: <266129.c1804681777@nixpkgs.nixlore.dev>
In-Reply-To: <266129@nixpkgs.nixlore.dev>
References: <266129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266129#issuecomment-1804681777
X-GitHub-Login: tu-maurice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right. I just looked into getting this to build again, but there seems to be a lot of other stuff wrong with this now. the icons folder is placed right next to bin and share etc. it should probably be somewhere below share/prayer/ it also contains an etc which should probably not exist. I can confirm the reply from the server is empty. There's also a few hardcoded absolute paths in one of the config files in the etc folder, like /usr/bin/passwd.

There's also no maintainer and it hasn't been touched in almost 4 years. It just happen to break when html-tidy got updated. I guess it's not worth the effort since nobody seems to use it. What do you think?
