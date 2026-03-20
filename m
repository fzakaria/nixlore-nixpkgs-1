From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postfix: modernize, cleanup
Date: Fri, 20 Mar 2026 00:21:44 +0000
Message-ID: <416840.c4094567578@nixpkgs.nixlore.dev>
In-Reply-To: <416840@nixpkgs.nixlore.dev>
References: <416840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416840#issuecomment-4094567578
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey folks. I'm upgrading to 24.11->25.11 and I'm trying to piece together this breaking change for postfix. From what I can tell, not even half of the settings I'm configuring in `extraConfig` have an option in `settings.main` now. How am I supposed to handle this? I currently have:

```nix
    extraConfig =
    ''
      home_mailbox = Maildir/
      virtual_alias_domains = lots.com of.org different.org domains.com here.com

      # Max email size ~20MB
      message_size_limit = 20480000

      # Prevent others from checking for valid emails
      disable_vrfy_command = yes

      # Deliver through procmail
      mailbox_command = ${pkgs.procmail}/bin/procmail -a "$EXTENSION"

      # Security
      smtpd_use_tls = yes
      smtpd_tls_cert_file = /var/lib/acme/pastespace.org/fullchain.pem
      smtpd_tls_key_file = /var/lib/acme/pastespace.org/key.pem
      smtpd_tls_session_cache_database = btree:''${queue_directory}/smtpd_scache
      smtpd_tls_wrappermode = no
      smtpd_tls_security_level = may
      smtpd_tls_eecdh_grade = ultra
      smtpd_tls_protocols = !SSLv2, !SSLv3
      smtpd_tls_auth_only = yes
      smtpd_tls_loglevel = 1

      smtpd_sasl_auth_enable = yes
      smtpd_sasl_type = dovecot
      smtpd_sasl_path = private/auth
      smtpd_sasl_authenticated_header = yes

      smtp_tls_security_level = may
      smtp_tls_eecdh_grade = ultra
      smtp_tls_cert_file = /var/lib/acme/pastespace.org/fullchain.pem
      smtp_tls_key_file = /var/lib/acme/pastespace.org/key.pem
      smtp_tls_session_cache_database = btree:''${queue_directory}/smtp_scache
      smtp_tls_loglevel = 1
      smtp_tls_CAfile = /etc/ssl/certs/ca-certificates.crt

      tls_random_source = dev:/dev/urandom
      tls_eecdh_strong_curve = prime256v1
      tls_eecdh_ultra_curve = secp384r1

      smtpd_relay_restrictions =
        permit_sasl_authenticated
        permit_mynetworks
        reject_unauth_destination

      smtpd_recipient_restrictions =
        permit_sasl_authenticated
        permit_mynetworks
        reject_unauth_destination
        reject_invalid_hostname
        reject_non_fqdn_hostname
        reject_non_fqdn_sender
        reject_non_fqdn_recipient
        reject_unknown_reverse_client_hostname

      smtpd_helo_restrictions =
        permit_sasl_authenticated
        permit_mynetworks
        reject_unknown_helo_hostname
        reject_invalid_hostname
        reject_unauth_pipelining
        reject_non_fqdn_hostname

      smtpd_helo_required = yes

      smtpd_data_restrictions =
        reject_unauth_pipelining
      smtpd_sender_restrictions =
        permit_sasl_authenticated
        permit_mynetworks
        reject_unknown_sender_domain
        reject_sender_login_mismatch
        reject_unauth_pipelining
        reject_non_fqdn_sender
        permit

      # OpenDKIM mail verification
      milter_default_action = accept
      milter_protocol = 6
      smtpd_milters = unix:/var/run/opendkim/opendkim.sock,unix:/run/rspamd/rspamd-milter.sock
      non_smtpd_milters = unix:/var/run/opendkim/opendkim.sock,unix:/run/rspamd/rspamd-milter.sock
    '';
```

In other words, these are all of the settings I'm configuring and whether or not they're supported in `settings.main`.

- [ ] home_mailbox
- [ ] virtual_alias_domains
- [x] message_size_limit
- [ ] disable_vrfy_command
- [ ] mailbox_command
- [ ] smtpd_use_tls
- [ ] smtpd_tls_cert_file
- [ ] smtpd_tls_key_file
- [ ] smtpd_tls_session_cache_database
- [ ] smtpd_tls_wrappermode
- [x] smtpd_tls_security_level
- [ ] smtpd_tls_eecdh_grade
- [ ] smtpd_tls_protocols
- [ ] smtpd_tls_auth_only
- [ ] smtpd_tls_loglevel
- [ ] smtpd_sasl_auth_enable
- [ ] smtpd_sasl_type
- [ ] smtpd_sasl_path
- [ ] smtpd_sasl_authenticated_header
- [ ] smtp_tls_security_level
- [ ] smtp_tls_eecdh_grade
- [ ] smtp_tls_cert_file
- [ ] smtp_tls_key_file
- [ ] smtp_tls_session_cache_database
- [ ] smtp_tls_loglevel
- [x] smtp_tls_CAfile
- [ ] tls_random_source
- [ ] tls_eecdh_strong_curve
- [ ] tls_eecdh_ultra_curve
- [ ] smtpd_relay_restrictions
- [ ] smtpd_recipient_restrictions
- [ ] smtpd_helo_restrictions
- [ ] smtpd_helo_required
- [ ] smtpd_data_restrictions
- [ ] smtpd_sender_restrictions
- [ ] milter_default_action
- [ ] milter_protocol
- [ ] smtpd_milters
- [ ] non_smtpd_milters
