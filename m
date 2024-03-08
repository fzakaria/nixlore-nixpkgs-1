From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Fri, 08 Mar 2024 07:54:10 +0000
Message-ID: <272380.c1985213341@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-1985213341
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats the general state of this? Should we continue to do cursed things like 
```
$ echo "com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar" | \
awk -F/ '{gsub(/[0-9a-f]{30,40}/, "", $0); gsub(/\./, "/", $1); printf "install -Dm444 %s $out/%s/%s/%s/%s\n", $0, $1, $2, $3, $NF}'
install -Dm444 com/squareup/okio okio 1.13.0  okio-1.13.0.jar $out/com/squareup/okio/okio/1.13.0/okio-1.13.0.jar
```
till this is merged, or just wait a month or so until this is in master?
