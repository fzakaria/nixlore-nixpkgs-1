From: "NHAS" <NHAS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: reverse_ssh
Date: Sun, 25 May 2025 02:14:40 +0000
Message-ID: <384404.c2907558996@nixpkgs.nixlore.dev>
In-Reply-To: <384404@nixpkgs.nixlore.dev>
References: <384404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384404#issuecomment-2907558996
X-GitHub-Login: NHAS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so its clear:

```sh
usage:  server [options] listen_address

Options:
  Data
	--datadir		Directory to search for keys, config files, and to store compile cache (defaults to working directory)
  Authorisation
	--insecure		Ignore authorized_controllee_keys file and allow any RSSH client to connect
	--openproxy		Allow any ssh client to do a dynamic remote forward (-R) and effectively allowing anyone to open a port on localhost on the server
  Network
	--tls			Enable TLS on socket (ssh/http over TLS)
	--tlscert		TLS certificate path
	--tlskey		TLS key path
	--webserver		(Depreciated) Enable webserver on the listen_address port
	--enable-client-downloads		Enable webserver and raw TCP to download clients
	--external_address	If the external IP and port of the RSSH server is different from the listening address, set that here
	--timeout		Set rssh client timeout (when a client is considered disconnected) defaults, in seconds, defaults to 5, if set to 0 timeout is disabled
  Utility
	--fingerprint		Print fingerprint and exit. (Will generate server key if none exists)
	--log-level		Change logging output levels (will set default log level for generated clients), [INFO,WARNING,ERROR,FATAL,DISABLED]
	--console-label		Change console label.  (Default: catcher)
```

The `--datadir` flag for the server allows the user to point to a folder where the server expects a private key of `id_ed25519`, if it doesnt find one it'll generate one there, along with some folders for caching builds.
