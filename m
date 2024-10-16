From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Wed, 16 Oct 2024 20:16:16 +0000
Message-ID: <349123.c2417860947@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2417860947
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try running with the following configuration added?

 ```nix
systemd.services.gotenberg.serviceConfig = {
	WorkingDirectory = "/run/gotenberg";
	RuntimeDirectory = "gotenberg";
};
```
