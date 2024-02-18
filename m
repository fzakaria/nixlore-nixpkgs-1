From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Sun, 18 Feb 2024 00:56:41 +0000
Message-ID: <283285.c1950673395@nixpkgs.nixlore.dev>
In-Reply-To: <283285@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#issuecomment-1950673395
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. I misslooked one field in "host#xxx.json". There is one more field named "private_key".

{
  "host_id": "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx",
  "host_name": "tokyo",
  "host_owner": "xxx@gmail.com",
  "host_secret_hash": "hmac:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx=",
  "oauth_refresh_token": "1//0...(~100 chars)...",
  "private_key": "...(~1600 chars)...=",
  "xmpp_login": "xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx@chromoting.gserviceaccount.com"
}

The field "host_id" in "host#xxx.settings.json" and "host#xxx.json" are identical.
The field "xmpp_login" in "host#xxx.settings.json" and "host#xxx.json" are also identical.

I check the host.json and host_unprivileged.json from another Windows machine.
All fields except "host_onwer" are different.
Should I try renaming the hostname to "tokyo" and check again if the hash is same or not?
