From: "getreu" <getreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: web-eid-app: can not sign with Estonian ID card
Date: Tue, 02 Apr 2024 08:04:30 +0000
Message-ID: <300435.c2031337701@nixpkgs.nixlore.dev>
In-Reply-To: <300435@nixpkgs.nixlore.dev>
References: <300435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300435#issuecomment-2031337701
X-GitHub-Login: getreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The manifest path was the problem. 

In the manual above, I replaced the line:

```sh
ln -s "$(dirname $(dirname $(realpath $(which web-eid))))/share/web-eid/eu.webeid.json" .
```

with 

```sh
ls -s "$(dirname $(dirname $(realpath $(which web-eid))))/lib/mozilla/native-messaging-hosts/eu.webeid.json" .
```

Below you find the corrected working procedure.
