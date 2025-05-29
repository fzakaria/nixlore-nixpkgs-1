From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42)
Date: Thu, 29 May 2025 14:44:40 +0000
Message-ID: <410912.c2919630339@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912#issuecomment-2919630339
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some experimenting to make sure that this PR (and #388463) will break as little existing dovecot setups as possible

***

Dovecot 2.3 with no config specified besides `enabled` & `package`, left is #388463 & right is this PR:
```
$ diff -y -W250 --suppress-common-lines 2_3_default.conf 2_3_rfc42_default.conf
# 2.3.21.1 (d492236fa0): /nix/store/b59wrk05p5rx2djxzd6fhr3y4x5sqf9q-dovecot.conf					    |	# 2.3.21.1 (d492236fa0): /nix/store/z4pi99vj6ixvvb8g4axgjz1dzgc9wys9-dovecot.conf
disable_plaintext_auth = no												    |	disable_plaintext_auth = yes
plugin {														    <
  sieve_extensions = 													    <
  sieve_global_extensions = 												    <
  sieve_pipe_bin_dir = /nix/store/phjdjmagvvxdcsza65w7wqcak66l1zi2-sieve-pipe-bins					    <
  sieve_plugins = 													    <
}															    <
ssl = no														    |	ssl = yes
ssl_dh = 														    |	ssl_dh = # hidden, use -P to show it
```
that sieve-pipe-bins dir is empty, so the only change here is ssl enabled by default & no plaintext auth by default... can be fixed, but idek if I should 'fix' those (`ssl_dh` has always defaulted to `true`, no clue why it shows up as changed - maybe left is silently hidden?)

***

Dovecot 2.4 with no config specified besides `enabled` & `package`, left is #388463 & right is this PR:
```
$ diff -y -W250 --suppress-common-lines 2_4_default.conf 2_4_rfc42_default.conf
# 2.4.0 (daeb6bc59c): /nix/store/c7h2fqqxipffkpw77bdkb1my82im2y8f-dovecot.conf						    |	# 2.4.0 (daeb6bc59c): /nix/store/8rn2cx51mmpqyf2y0qq1qgvds2srb9np-dovecot.conf
auth_allow_cleartext = yes												    <
mail_path = /var/spool/mail/${user}											    |	mail_home = /var/spool/mail/%{user}
sieve_extensions = 													    <
sieve_global_extensions = 												    <
sieve_pipe_bin_dir = /nix/store/phjdjmagvvxdcsza65w7wqcak66l1zi2-sieve-pipe-bins					    <
sieve_plugins = 													    <
ssl = no														    <
															    >	passdb pam {
															    >	  driver = pam
															    >	  service_name = dovecot2
															    >	}
															    >	ssl_server {
															    >	  dh_file = /var/lib/dhparams/dovecot2.pem
															    >	}
}															    <
passdb pam {														    <
  driver = pam														    <
  service_name = dovecot2												    <
```
`mail_path` got removed in Dovecot 2.4

***

This one is probably the most important one: #388463 doesn't change anything for Dovecot 2.3 - which is what everybody using the module currently has - and I'm comparing it against this PR.

Dovecot 2.3 with a value for pretty much every option, left is #388463 & right is this PR:
```
$ diff -y -W250 --suppress-common-lines 2_3_test-config.conf 2_3_rfc42_test-config.conf
# 2.3.21.1 (d492236fa0): /nix/store/z0k2mij9jvxmfdba7z40swbq0vkiblii-dovecot.conf					    |	# 2.3.21.1 (d492236fa0): /nix/store/wilvwczk7i9q9p0636zwiad8rbj5y12x-dovecot.conf
# OS: Linux 6.12.20 x86_64 NixOS 25.11 (Xantusia) 									    |	# OS: Linux 6.12.20 x86_64 NixOS 25.11 (Xantusia) btrfs
mail_location = maildir:/mail/location											    |	mail_location = maildir:/var/spool/mail/%u
mail_plugins = " quota idksomeplugin"											    |	mail_plugins = " idksomeplugin"
  quota = count:User quota												    <
  quota_grace = 10%%													    <
  quota_rule = *:storage=5G												    <
  quota_status_nouser = DUNNO												    <
  quota_status_overquota = 552 5.2.2 Mailbox is full									    <
  quota_status_success = DUNNO												    <
  quota_vsizes = yes													    <
  sieve_global_extensions = +vnd.dovecot.pipe +vnd.dovecot.environment							    |	  sieve_global_extensions = +vnd.dovecot.environment +vnd.dovecot.pipe
  sieve_plugins = sieve_imapsieve sieve_extprograms sieve_extprograms							    |	  sieve_plugins = sieve_extprograms sieve_imapsieve sieve_extprograms
service quota-status {													    <
  chroot = 														    <
  client_limit = 1													    <
  drop_priv_before_exec = no												    <
  executable = /nix/store/0s3jdybs268d0iqg39ifslkn69k0m5i1-dovecot-2.3.21.1/libexec/dovecot/quota-status -p postfix	    <
  extra_groups = 													    <
  group = 														    <
  idle_kill = 0														    <
  inet_listener {													    <
    address = 														    <
    haproxy = no													    <
    port = 1234														    <
    reuse_port = no													    <
    ssl = no														    <
  }															    <
  privileged_group = 													    <
  process_limit = 0													    <
  process_min_avail = 0													    <
  protocol = 														    <
  service_count = 0													    <
  type = 														    <
  user = 														    <
  vsz_limit = 18446744073709551615 B											    <
}															    <
ssl_ca = </var/lib/acme/example.com/chain.pem										    |	ssl_ca =
ssl_cert = </var/lib/acme/example.com/cert.pem										    |	ssl_cert =
ssl_key = # hidden, use -P to show it											    |	ssl_key =
protocol imap {														    <
  mail_plugins = " quota idksomeplugin imap_quota"									    <
}															    <
  mail_plugins = " quota idksomeplugin sieve"										    |	  mail_plugins = " idksomeplugin sieve idksomeplugin"
```
- `services.dovecot2.mailLocation` -> got removed in this PR
- `quota*` -> got removed in this PR (which is also why `protocol imap` doesn't show up on the right)
- `ssl_*` -> I used the removed options (`sslServerKey`, `sslServerCert`, `sslCACert`) in my test config, which is why the values aren't present in the diff. When building the config (instead of just the config file like I did here), the `mkRemovedOptionModule` throws correctly on these options.

let's also compare current `master` (left) against this PR (#410912, right) - again with a test config that sets pretty much every option:
```
$ diff -y -W250 --suppress-common-lines 2_3_master_test-config.conf 2_3_rfc42_test-config.conf
# 2.3.21.1 (d492236fa0): /nix/store/z0k2mij9jvxmfdba7z40swbq0vkiblii-dovecot.conf					    |	# 2.3.21.1 (d492236fa0): /nix/store/wilvwczk7i9q9p0636zwiad8rbj5y12x-dovecot.conf
# OS: Linux 6.12.20 x86_64 NixOS 25.11 (Xantusia) 									    |	# OS: Linux 6.12.20 x86_64 NixOS 25.11 (Xantusia) btrfs
mail_location = maildir:/mail/location											    |	mail_location = maildir:/var/spool/mail/%u
mail_plugins = " quota idksomeplugin"											    |	mail_plugins = " idksomeplugin"
  quota = count:User quota												    <
  quota_grace = 10%%													    <
  quota_rule = *:storage=5G												    <
  quota_status_nouser = DUNNO												    <
  quota_status_overquota = 552 5.2.2 Mailbox is full									    <
  quota_status_success = DUNNO												    <
  quota_vsizes = yes													    <
  sieve_global_extensions = +vnd.dovecot.pipe +vnd.dovecot.environment							    |	  sieve_global_extensions = +vnd.dovecot.environment +vnd.dovecot.pipe
  sieve_plugins = sieve_imapsieve sieve_extprograms sieve_extprograms							    |	  sieve_plugins = sieve_extprograms sieve_imapsieve sieve_extprograms
service quota-status {													    <
  chroot = 														    <
  client_limit = 1													    <
  drop_priv_before_exec = no												    <
  executable = /nix/store/0s3jdybs268d0iqg39ifslkn69k0m5i1-dovecot-2.3.21.1/libexec/dovecot/quota-status -p postfix	    <
  extra_groups = 													    <
  group = 														    <
  idle_kill = 0														    <
  inet_listener {													    <
    address = 														    <
    haproxy = no													    <
    port = 1234														    <
    reuse_port = no													    <
    ssl = no														    <
  }															    <
  privileged_group = 													    <
  process_limit = 0													    <
  process_min_avail = 0													    <
  protocol = 														    <
  service_count = 0													    <
  type = 														    <
  user = 														    <
  vsz_limit = 18446744073709551615 B											    <
}															    <
ssl_ca = </var/lib/acme/example.com/chain.pem										    |	ssl_ca =
ssl_cert = </var/lib/acme/example.com/cert.pem										    |	ssl_cert =
ssl_key = # hidden, use -P to show it											    |	ssl_key =
protocol imap {														    <
  mail_plugins = " quota idksomeplugin imap_quota"									    <
}															    <
  mail_plugins = " quota idksomeplugin sieve"										    |	  mail_plugins = " idksomeplugin sieve idksomeplugin"
```
same result

***

shouldn't matter much, but let's compare the same config on #388463 with this one, but for Dovecot 2.4 instead of 2.3:
```
$ diff -y -W250 --suppress-common-lines 2_4_test-config.conf 2_4_rfc42_test-config.conf
# 2.4.0 (daeb6bc59c): /nix/store/f4qdiwjm2axx726wncd9kkhs5qmk49k4-dovecot.conf						    |	# 2.4.0 (daeb6bc59c): /nix/store/r4nxj60skwn8kn8xsv5sy5wza1kzr347-dovecot.conf
```
***

conclusion:

- quota breaks - options got removed
- ssl options break - options got removed

and I found some small bugs / things I overlooked while doing this too
