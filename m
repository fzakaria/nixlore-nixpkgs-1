From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-sabnzbd-exporter: disable DynamicUser
Date: Mon, 11 Dec 2023 09:37:44 +0000
Message-ID: <271751.c1849659230@nixpkgs.nixlore.dev>
In-Reply-To: <271751@nixpkgs.nixlore.dev>
References: <271751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271751#issuecomment-1849659230
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a benefit to running this particular service with DynamicUser=true? 

DynamicUser exempts the additional effort to create a user (`users.users.xxx = {}`). It also provides additional security benifits -- the file created by this service is only accessible by the service, and `RemoveIPC`, `PrivateTmp`, `ProtectSystem`, `ProtectHome`, `NoNewPrivileges`, `RestrictSUIDSGID` etc. are automatically implied.
