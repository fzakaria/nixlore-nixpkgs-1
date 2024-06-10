From: "andresgongora" <andresgongora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: create RunTime directory during install
Date: Mon, 10 Jun 2024 18:20:44 +0000
Message-ID: <318869.c2159014698@nixpkgs.nixlore.dev>
In-Reply-To: <318869@nixpkgs.nixlore.dev>
References: <318869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318869#issuecomment-2159014698
X-GitHub-Login: andresgongora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, this change is **not** needed. `ddclient` runs as a service, and when it does it creates the directory `/run/ddclient/` for the duration of its execution, allowing it to run as intended.

For whomever stumbles uppon this, it can be triggered with
```
sudo systemctl start ddclient.service.
```
Also, if you want to run it manually and you have a config file, you can do so with
```
sudo ddclient -file <path/to/your/secret/config/file> -daemon=0 -debug -verbose -noquiet
```
