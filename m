From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] explo: init at 1.0.1
Date: Tue, 08 Jul 2025 03:23:10 +0000
Message-ID: <421299.rc2191394996@nixpkgs.nixlore.dev>
In-Reply-To: <421299@nixpkgs.nixlore.dev>
References: <421299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421299#discussion_r2191394996
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/env-path.patch b/pkgs/by-name/ex/explo/env-path.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/config/config.go
> ++++ b/src/config/config.go
> +@@ -92,7 +92,7 @@ type Listenbrainz struct {
> +
> + func ReadEnv() Config {
> + 	var cfg Config
> +-	if err := cleanenv.ReadConfig("./.env", &cfg); err != nil {
> ++	if err := cleanenv.ReadConfig("%ENV_PATH%", &cfg); err != nil {

```suggestion
+	if err := cleanenv.ReadConfig("@ENV_PATH@", &cfg); err != nil {
```
