From: "ninofaivre" <ninofaivre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/paperless:_Update_PrivateNetwork_in_case_?= =?utf-8?q?of_using_SQLite_for_pa=E2=80=A6?=
Date: Thu, 10 Apr 2025 12:47:40 +0000
Message-ID: <388414.c2792645765@nixpkgs.nixlore.dev>
In-Reply-To: <388414@nixpkgs.nixlore.dev>
References: <388414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388414#issuecomment-2792645765
X-GitHub-Login: ninofaivre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> 1. We cannot solve that in any way without IFD, so just don't do it 😅
>        
>        * unless we break the deployment at runtime
> 
>     2. Maybe it is just used as an absolute path like /run/some.socket?

1) So do we just hope users are not going to set silly settings in environmentFile ? If so maybe a warning should be added in the doc ?
2) Yeah, I think checking for a / at the start of PAPERLESS_DBHOST is enough, if it is an absolute path we know we can set PrivateNetwork to true.
