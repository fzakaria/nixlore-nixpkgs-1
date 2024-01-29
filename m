From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mail/dovecot2: re-introduce extra settings and rename `sieveScripts`
Date: Mon, 29 Jan 2024 09:31:59 +0000
Message-ID: <281001.c1914298106@nixpkgs.nixlore.dev>
In-Reply-To: <281001@nixpkgs.nixlore.dev>
References: <281001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281001#issuecomment-1914298106
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There still seem to be some problems, the generated dovecot conf contains these lines:
```
plugin {
    imapsieve_mailbox1_before = file:/var/lib/dovecot/imapsieve/before/report-spam.sieve
  imapsieve_mailbox1_causes = COPY,APPEND
  imapsieve_mailbox1_name = Junk
  imapsieve_mailbox2_before = file:/var/lib/dovecot/imapsieve/before/report-ham.sieve
  imapsieve_mailbox2_causes = COPY
  imapsieve_mailbox2_from = Junk
  imapsieve_mailbox2_name = *
  sieve = file:/var/sieve/%u/scripts;active=/var/sieve/%u/active.sieve
  sieve_after = /var/lib/dovecot/sieve//nix/store/gca1qh0ipsqf7c9h3z7jcagygcpkadbi-spam.sieve
  sieve_after2 = /var/lib/dovecot/sieve//nix/store/5126h7gj5jnmppj2ynxacw0yqibx2qd7-custom-spam.sieve
  sieve_default = file:/var/sieve/%u/default.sieve
  sieve_default_name = default
  sieve_extensions = +editheader +fileinto
  sieve_global_extensions = +vnd.dovecot.pipe
  sieve_pipe_bin_dir = /nix/store/bflj5daxrrfmlj64anfq5dydwd5xrfjb-sieve-pipe-bins
  sieve_plugins = sieve_imapsieve sieve_extprograms
}
```
The location for `sieve_after` and `sieve_after2` is not correct.

This is with this PR and [the SNM PR](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/316) applied.

My config is at https://github.com/chvp/nixos-config/blob/main/modules/services/mail/default.nix
