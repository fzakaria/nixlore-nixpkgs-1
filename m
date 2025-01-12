From: "kleifgch" <kleifgch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud-Client did not start: Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Date: Sun, 12 Jan 2025 00:11:30 +0000
Message-ID: <368365.c2585488802@nixpkgs.nixlore.dev>
In-Reply-To: <368365@nixpkgs.nixlore.dev>
References: <368365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368365#issuecomment-2585488802
X-GitHub-Login: kleifgch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad it is working. For your HomeManager config you might also want to consider using the nixGL module already provided by HM. This should enable you to configure
```
nixGL.packages = import (builtins.fetchTarball [...]) {};
home.packages = with pkgs; [
  .....
  .....
  (config.lib.nixGL.wrap nextcloud-client)
  .....
  .....
];
```
or something similar
