From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sequoia-sq: 1.1.0 -> 1.2.0
Date: Mon, 10 Feb 2025 18:13:40 +0000
Message-ID: <380960.c2648862655@nixpkgs.nixlore.dev>
In-Reply-To: <380960@nixpkgs.nixlore.dev>
References: <380960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380960#issuecomment-2648862655
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A test failed on my machine:

```log

failures:

---- cli::download::sq_download stdout ----
Testing example from src/cli/download.rs:30
Executing: ["sq", "cert", "import", "debian/debian-cd-signing-key.pgp"]
Executing: ["sq", "download", "--url=file://debian/SHA512SUMS", "--signature-url=file://debian/SHA512SUMS.sign", "--signer=DF9B9C49EAA9298432589D76DA87E80D6294BE9B", "--output=SHA512SUMS"]
example:src/cli/download.rs:30: executing example #2: Unexpected failure.
code=1
stderr=`\`\`\`\`\`

  Error: builder error
because: OpenSSL error
\`\`\`
\`\`\`
command=`cd "/build/.tmpfZF2LZ" && SEQUOIA_CERT_STORE="/build/.tmpfZF2LZ/cert-store" SEQUOIA_CRYPTO_POLICY="/build/.tmpfZF2LZ/empty-policy.toml" SEQUOIA_HOME="/build/.tmpfZF2LZ/home" SEQUOIA_KEY_STORE="/build/.tmpfZF2LZ/key-store" "/build/source/target/x86_64-unknown-linux-gnu/release/sq" "--batch" "download" "--url=file://debian/SHA512SUMS" "--signature-url=file://debian/SHA512SUMS.sign" "--signer=DF9B9C49EAA9298432589D76DA87E80D6294BE9B" "--output=SHA512SUMS"`
code=1
stdout=""
stderr=\`\`\`

  Error: builder error
because: OpenSSL error
\`\`\`


thread 'cli::download::sq_download' panicked at src/cli/download.rs:30:1:
executing example failed
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    cli::download::sq_download

test result: FAILED. 99 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.39s

```
