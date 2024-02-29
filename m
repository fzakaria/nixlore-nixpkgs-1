From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 29 Feb 2024 18:56:26 +0000
Message-ID: <287632.c1971770586@nixpkgs.nixlore.dev>
In-Reply-To: <287632@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#issuecomment-1971770586
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking, Sandro.

This appears to be a [known issue](https://github.com/rust-lang/rust-bindgen/issues/2693) with bindgen < 0.69.
pgrx 0.11.3 and upwards pull in bindgen >= 0.69.

pgvecto.rs 0.2.0 depends on pgrx 0.11.2 and thus does not include the fix yet, but will include it in the next release.
Thus I removed aarch64 from the platform list again, and will add it back with the next release of pgvecto.rs.
