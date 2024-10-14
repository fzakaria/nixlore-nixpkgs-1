From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localsend: fails to launch
Date: Mon, 14 Oct 2024 15:03:03 +0000
Message-ID: <348345.c2411533908@nixpkgs.nixlore.dev>
In-Reply-To: <348345@nixpkgs.nixlore.dev>
References: <348345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348345#issuecomment-2411533908
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream Localsend project does not have a version like 1.15.4-unstable-2024-09-25;

I thought you were mentioning Flutter versions, not localsend versions.

I believe I did find the issue, https://github.com/localsend/localsend/blob/main/app/linux/my_application.cc#L58 needs to use `gtk_widget_show` and not realize.
