From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: l2tp strongswan with networkmanager not working
Date: Thu, 25 Sep 2025 08:46:06 +0000
Message-ID: <375352.c3332913759@nixpkgs.nixlore.dev>
In-Reply-To: <375352@nixpkgs.nixlore.dev>
References: <375352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375352#issuecomment-3332913759
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexshpilkin:

I gave it a try by removing the empty /etc/strongswan.conf I created, and then applying your patch to my nixpkgs.

That does solve the problem of missing strongswan.conf, but to me it seems like it can't find /etc/ipsec.secrets instead. There's a pre-shared key in there.

Here's my logs:

`journalctl -u NetworkManager.service`
```
sep 25 10:33:03 basar nm-l2tp-service[173450]: nm-l2tp-service (version 1.20.20) starting...
sep 25 10:33:03 basar nm-l2tp-service[173450]: Check port 1701
sep 25 10:33:03 basar nm-l2tp-service[173450]: /nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/bin/ipsec status > /dev/null 2>&1
sep 25 10:33:03 basar nm-l2tp-service[173450]: /nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/bin/ipsec start  --conf /var/run/nm-l2tp-0f82142d-e7f2-4b8c-b036-27bc3dfbee8b/ipsec.conf --debug
sep 25 10:33:03 basar NetworkManager[173466]: Starting strongSwan 5.9.14 IPsec [starter]...
sep 25 10:33:03 basar ipsec_starter[173466]: Starting strongSwan 5.9.14 IPsec [starter]...
sep 25 10:33:03 basar NetworkManager[173466]: Loading config setup
sep 25 10:33:03 basar NetworkManager[173466]: Loading conn '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:33:03 basar ipsec_starter[173466]: Loading config setup
sep 25 10:33:03 basar ipsec_starter[173466]: Loading conn '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:33:03 basar ipsec_starter[173469]: Attempting to start charon...
sep 25 10:33:03 basar charon[173470]: 00[DMN] Starting IKE charon daemon (strongSwan 5.9.14, Linux 6.12.48, x86_64)
sep 25 10:33:03 basar charon[173470]: 00[CFG] PKCS11 module '<name>' lacks library path
sep 25 10:33:03 basar charon[173470]: 00[LIB] providers loaded by OpenSSL: legacy default
sep 25 10:33:03 basar charon[173470]: 00[CFG] using '/nix/store/42vdwq73jab6k8sb1czya5g621m7w2w4-openresolv-3.13.2/sbin/resolvconf' to install DNS servers
sep 25 10:33:03 basar charon[173470]: 00[CFG] dnscert plugin is disabled
sep 25 10:33:03 basar charon[173470]: 00[NET] using forecast interface wlp0s20f3
sep 25 10:33:03 basar charon[173470]: 00[CFG] joining forecast multicast groups: 224.0.0.1,224.0.0.22,224.0.0.251,224.0.0.252,239.255.255.250
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading ca certificates from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/cacerts'
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading aa certificates from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/aacerts'
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading ocsp signer certificates from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/ocspcerts'
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading attribute certificates from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/acerts'
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading crls from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/crls'
sep 25 10:33:03 basar charon[173470]: 00[CFG] loading secrets from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.secrets'
sep 25 10:33:03 basar charon[173470]: 00[CFG] opening triplet file /nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.d/triplets.dat failed: No such file or directory
sep 25 10:33:03 basar charon[173470]: 00[CFG] loaded 0 RADIUS server configurations
sep 25 10:33:03 basar charon[173470]: 00[CFG] no script for ext-auth script defined, disabled
sep 25 10:33:03 basar charon[173470]: 00[LIB] loaded plugins: charon unbound pkcs11 aesni aes des rc2 sha2 sha1 md5 mgf1 rdrand random nonce x509 revocation constraints acert pubkey pkcs1 pkcs7 pkcs12 pgp dnskey sshkey dnscert pem openssl pkcs8 af-alg fips-prf gmp curve25519 chapoly xcbc cmac hmac kdf gcm drbg curl attr kernel-netlink resolve socket-default connmark forecast farp stroke vici updown eap-identity eap-sim eap-sim-pcsc eap-aka eap-aka-3gpp2 eap-simaka-pseudonym eap-simaka-reauth eap-md5 eap-gtc eap-mschapv2 eap-radius xauth-generic xauth-eap xauth-pam dhcp counters
sep 25 10:33:03 basar charon[173470]: 00[JOB] spawning 16 worker threads
sep 25 10:33:03 basar ipsec_starter[173469]: charon (173470) started after 40 ms
sep 25 10:33:03 basar charon[173470]: 09[CFG] received stroke: add connection '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:33:03 basar charon[173470]: 09[CFG] added configuration '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:33:04 basar charon[173470]: 11[CFG] rereading secrets
sep 25 10:33:04 basar charon[173470]: 11[CFG] loading secrets from '/nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/etc/ipsec.secrets'
sep 25 10:33:04 basar nm-l2tp-service[173450]: /nix/store/azyikbckklqbavnjl5zdvvpb4yb0f3lz-strongswan-5.9.14/bin/ipsec up 0f82142d-e7f2-4b8c-b036-27bc3dfbee8b
sep 25 10:33:04 basar charon[173470]: 13[CFG] received stroke: initiate '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:33:04 basar charon[173470]: 14[IKE] initiating Main Mode IKE_SA 0f82142d-e7f2-4b8c-b036-27bc3dfbee8b[1] to xxx.xxx.xxx.xxx
sep 25 10:33:04 basar charon[173470]: 14[IKE] initiating Main Mode IKE_SA 0f82142d-e7f2-4b8c-b036-27bc3dfbee8b[1] to xxx.xxx.xxx.xxx
sep 25 10:33:04 basar charon[173470]: 14[ENC] generating ID_PROT request 0 [ SA V V V V V ]
sep 25 10:33:04 basar charon[173470]: 14[NET] sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (276 bytes)
sep 25 10:33:05 basar charon[173470]: 01[NET] received packet: from xxx.xxx.xxx.xxx[500] to 172.20.10.2[500] (188 bytes)
sep 25 10:33:05 basar charon[173470]: 01[ENC] parsed ID_PROT response 0 [ SA V V V V V ]
sep 25 10:33:05 basar charon[173470]: 01[IKE] received NAT-T (RFC 3947) vendor ID
sep 25 10:33:05 basar charon[173470]: 01[IKE] received DPD vendor ID
sep 25 10:33:05 basar charon[173470]: 01[ENC] received unknown vendor ID: 82:99:03:17:57:a3:60:82:c6:a6:21:de:00:00:00:00
sep 25 10:33:05 basar charon[173470]: 01[IKE] received FRAGMENTATION vendor ID
sep 25 10:33:05 basar charon[173470]: 01[IKE] received FRAGMENTATION vendor ID
sep 25 10:33:05 basar charon[173470]: 01[CFG] selected proposal: IKE:AES_CBC_256/HMAC_SHA1_96/PRF_HMAC_SHA1/MODP_3072
sep 25 10:33:05 basar charon[173470]: 01[ENC] generating ID_PROT request 0 [ KE No NAT-D NAT-D ]
sep 25 10:33:05 basar charon[173470]: 01[NET] sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (500 bytes)
sep 25 10:33:05 basar charon[173470]: 04[NET] received packet: from xxx.xxx.xxx.xxx[500] to 172.20.10.2[500] (484 bytes)
sep 25 10:33:05 basar charon[173470]: 04[ENC] parsed ID_PROT response 0 [ KE No NAT-D NAT-D ]
sep 25 10:33:05 basar charon[173470]: 04[IKE] no shared key found for '172.20.10.2'[172.20.10.2] - '%any'[xxx.xxx.xxx.xxx]
sep 25 10:33:05 basar charon[173470]: 04[IKE] no shared key found for 172.20.10.2 - xxx.xxx.xxx.xxx
sep 25 10:33:05 basar charon[173470]: 04[ENC] generating INFORMATIONAL_V1 request 2249745917 [ N(INVAL_KE) ]
sep 25 10:33:05 basar NetworkManager[173533]: initiating Main Mode IKE_SA 0f82142d-e7f2-4b8c-b036-27bc3dfbee8b[1] to xxx.xxx.xxx.xxx
sep 25 10:33:05 basar NetworkManager[173533]: generating ID_PROT request 0 [ SA V V V V V ]
sep 25 10:33:05 basar NetworkManager[173533]: sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (276 bytes)
sep 25 10:33:05 basar NetworkManager[173533]: received packet: from xxx.xxx.xxx.xxx[500] to 172.20.10.2[500] (188 bytes)
sep 25 10:33:05 basar NetworkManager[173533]: parsed ID_PROT response 0 [ SA V V V V V ]
sep 25 10:33:05 basar NetworkManager[173533]: received NAT-T (RFC 3947) vendor ID
sep 25 10:33:05 basar NetworkManager[173533]: received DPD vendor ID
sep 25 10:33:05 basar NetworkManager[173533]: received unknown vendor ID: 82:99:03:17:57:a3:60:82:c6:a6:21:de:00:00:00:00
sep 25 10:33:05 basar NetworkManager[173533]: received FRAGMENTATION vendor ID
sep 25 10:33:05 basar NetworkManager[173533]: received FRAGMENTATION vendor ID
sep 25 10:33:05 basar NetworkManager[173533]: selected proposal: IKE:AES_CBC_256/HMAC_SHA1_96/PRF_HMAC_SHA1/MODP_3072
sep 25 10:33:05 basar NetworkManager[173533]: generating ID_PROT request 0 [ KE No NAT-D NAT-D ]
sep 25 10:33:05 basar NetworkManager[173533]: sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (500 bytes)
sep 25 10:33:05 basar NetworkManager[173533]: received packet: from xxx.xxx.xxx.xxx[500] to 172.20.10.2[500] (484 bytes)
sep 25 10:33:05 basar NetworkManager[173533]: parsed ID_PROT response 0 [ KE No NAT-D NAT-D ]
sep 25 10:33:05 basar NetworkManager[173533]: no shared key found for '172.20.10.2'[172.20.10.2] - '%any'[xxx.xxx.xxx.xxx]
sep 25 10:33:05 basar NetworkManager[173533]: no shared key found for 172.20.10.2 - xxx.xxx.xxx.xxx
sep 25 10:33:05 basar NetworkManager[173533]: generating INFORMATIONAL_V1 request 2249745917 [ N(INVAL_KE) ]
sep 25 10:33:05 basar NetworkManager[173533]: sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (56 bytes)
sep 25 10:33:05 basar NetworkManager[173533]: establishing connection '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b' failed
sep 25 10:33:05 basar charon[173470]: 04[NET] sending packet: from 172.20.10.2[500] to xxx.xxx.xxx.xxx[500] (56 bytes)
sep 25 10:33:05 basar NetworkManager[173539]: Stopping strongSwan IPsec...
sep 25 10:33:05 basar charon[173470]: 00[DMN] SIGINT received, shutting down
sep 25 10:33:05 basar ipsec_starter[173469]: child 173470 (charon) has quit (exit code 0)
sep 25 10:33:05 basar ipsec_starter[173469]: 
sep 25 10:33:05 basar ipsec_starter[173469]: charon stopped after 200 ms
sep 25 10:33:05 basar ipsec_starter[173469]: ipsec starter stopped
sep 25 10:33:05 basar nm-l2tp-service[173450]: Could not establish IPsec connection.
sep 25 10:33:05 basar nm-l2tp-service[173450]: g_dbus_method_invocation_take_error: assertion 'error != NULL' failed
```
Edit:

Here's without the overlay but with an empty `/etc/strongswan.conf`:

`journalctl -u NetworkManager.service`
```
sep 25 10:59:00 basar nm-l2tp-service[197462]: nm-l2tp-service (version 1.20.20) starting...
sep 25 10:59:02 basar nm-l2tp-service[197462]: Check port 1701
sep 25 10:59:02 basar nm-l2tp-service[197462]: /nix/store/h29z8nhhjmg87haxc884l2gr211n2wi9-strongswan-5.9.14/bin/ipsec status > /dev/null 2>&1
sep 25 10:59:02 basar nm-l2tp-service[197462]: /nix/store/h29z8nhhjmg87haxc884l2gr211n2wi9-strongswan-5.9.14/bin/ipsec start  --conf /var/run/nm-l2tp-0f82142d-e7f2-4b8c-b036-27bc3dfbee8b/ipsec.conf --debug
sep 25 10:59:02 basar NetworkManager[197486]: Starting strongSwan 5.9.14 IPsec [starter]...
sep 25 10:59:02 basar NetworkManager[197486]: Loading config setup
sep 25 10:59:02 basar NetworkManager[197486]: Loading conn '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:59:02 basar ipsec_starter[197486]: Starting strongSwan 5.9.14 IPsec [starter]...
sep 25 10:59:02 basar ipsec_starter[197486]: Loading config setup
sep 25 10:59:02 basar ipsec_starter[197486]: Loading conn '0f82142d-e7f2-4b8c-b036-27bc3dfbee8b'
sep 25 10:59:02 basar ipsec_starter[197489]: Attempting to start charon...
sep 25 10:59:02 basar charon[197490]: 00[DMN] Starting IKE charon daemon (strongSwan 5.9.14, Linux 6.12.48, x86_64)
sep 25 10:59:02 basar charon[197490]: 00[LIB] providers loaded by OpenSSL: legacy default
sep 25 10:59:02 basar charon[197490]: 00[CFG] using '/nix/store/42vdwq73jab6k8sb1czya5g621m7w2w4-openresolv-3.13.2/sbin/resolvconf' to install DNS servers
sep 25 10:59:02 basar charon[197490]: 00[CFG] dnscert plugin is disabled
sep 25 10:59:02 basar charon[197490]: 00[NET] using forecast interface docker0
sep 25 10:59:02 basar charon[197490]: 00[CFG] joining forecast multicast groups: 224.0.0.1,224.0.0.22,224.0.0.251,224.0.0.252,239.255.255.250
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading ca certificates from '/etc/ipsec.d/cacerts'
sep 25 10:59:02 basar charon[197490]: 00[LIB] opening directory '/etc/ipsec.d/cacerts' failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG]   reading directory failed
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading aa certificates from '/etc/ipsec.d/aacerts'
sep 25 10:59:02 basar charon[197490]: 00[LIB] opening directory '/etc/ipsec.d/aacerts' failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG]   reading directory failed
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading ocsp signer certificates from '/etc/ipsec.d/ocspcerts'
sep 25 10:59:02 basar charon[197490]: 00[LIB] opening directory '/etc/ipsec.d/ocspcerts' failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG]   reading directory failed
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading attribute certificates from '/etc/ipsec.d/acerts'
sep 25 10:59:02 basar charon[197490]: 00[LIB] opening directory '/etc/ipsec.d/acerts' failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG]   reading directory failed
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading crls from '/etc/ipsec.d/crls'
sep 25 10:59:02 basar charon[197490]: 00[LIB] opening directory '/etc/ipsec.d/crls' failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG]   reading directory failed
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading secrets from '/etc/ipsec.secrets'
sep 25 10:59:02 basar charon[197490]: 00[CFG] loading secrets from '/etc/ipsec.d/ipsec.nm-l2tp.secrets'
sep 25 10:59:02 basar charon[197490]: 00[CFG]   loaded IKE secret for %any
sep 25 10:59:02 basar charon[197490]: 00[CFG] opening triplet file /etc/ipsec.d/triplets.dat failed: No such file or directory
sep 25 10:59:02 basar charon[197490]: 00[CFG] loaded 0 RADIUS server configurations
sep 25 10:59:02 basar charon[197490]: 00[CFG] no script for ext-auth script defined, disabled
[...]
sep 25 10:59:03 basar nm-l2tp-service[197462]: strongSwan IPsec connection is up.
sep 25 10:59:03 basar nm-l2tp-service[197462]: /nix/store/kvm87v15wi000zrgilx07iy6cdlzq0b8-xl2tpd-1.3.19/bin/xl2tpd -D -c /var/run/nm-l2tp-0f82142d-e7f2-4b8c-b036-27bc3dfbee8b/xl2tpd.conf -C /var/run/nm-l2tp-0f82142d-e7f2-4b8c-b036-27bc3dfbee8b/xl2tpd-control -p /var/run/nm-l2tp-0f82142d-e7f2-4b8c-b036-27bc3dfbee8b/xl2tpd.pid
[...]
```
