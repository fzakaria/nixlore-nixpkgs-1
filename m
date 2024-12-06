From: "cafrays" <cafrays@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Step-CA systemd is using wrong user
Date: Fri, 06 Dec 2024 15:35:26 +0000
Message-ID: <359076.c2523511119@nixpkgs.nixlore.dev>
In-Reply-To: <359076@nixpkgs.nixlore.dev>
References: <359076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359076#issuecomment-2523511119
X-GitHub-Login: cafrays
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 Yes the db path is listed there.
```
StepCA:~/.step/config]$ cat ca.json
{
	"root": "/home/step/.step/certs/root_ca.crt",
	"federatedRoots": null,
	"crt": "/home/step/.step/certs/intermediate_ca.crt",
	"key": "/home/step/.step/secrets/intermediate_ca_key",
	"address": ":443",
	"insecureAddress": "",
	"dnsNames": [
		"192.168.20.30"
	],
	"logger": {
		"format": "text"
	},
	"db": {
		"type": "badgerv2",
		"dataSource": "/home/step/.step/db",
		"badgerFileLoadingMode": ""
	},
```
This is what journalctl is showing
```
Nov 26 15:38:30 StepCA step-ca[13037]: Error opening database of Type badgerv2: error opening Badger database: Invalid Dir: "/home/step/.step/db": stat /home/step/.step/db: permission denied
```
