From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Fri, 11 Apr 2025 19:18:16 +0000
Message-ID: <394969.c2797835807@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2797835807
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So therefor just as double check, you did not have `printing.drivers` set  before? 
Also IMHO you can remove `epson-escpr2` from `environment.systemPackages` it just needs to be pulled by the cups drivers.

With that setup you then can still reproduce, is that correct?

edit: 
Downgraded my notebook to 24.11, added the printer via auto discovery to the system settings, just prints fine via the filter.
So i am not sure how to reproduce it.

```
Apr 13 19:09:46 zenbook cupsd[2671]: [CGI] ippfind (PID 6375) stopped with status 3!
Apr 13 19:09:46 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 146393 CUPS-Get-PPDs -
Apr 13 19:09:59 zenbook cupsd[2671]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 523 CUPS-Add-Modify-Printer successful-ok
Apr 13 19:09:59 zenbook cupsd[2671]: Setting ET-3750_Series device-uri to "dnssd://EPSON%20ET-3750%20Series._ipp._tcp.local/?uuid=cfe92100-67c4-11d4-a45f-f8d0273c2a74" (was "file:///dev/null".)
Apr 13 19:09:59 zenbook cupsd[2671]: Setting ET-3750_Series printer-is-accepting-jobs to 1 (was 0.)
Apr 13 19:09:59 zenbook cupsd[2671]: Setting ET-3750_Series printer-is-shared to 0 (was 0.)
Apr 13 19:09:59 zenbook cupsd[2671]: Setting ET-3750_Series printer-state to 3 (was 5.)
Apr 13 19:09:59 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:09:59 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:09:59 zenbook cupsd[2671]: Registering ICC color profiles for "ET-3750_Series".
Apr 13 19:09:59 zenbook cupsd[2671]: CreateDevice failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:09:59 zenbook cupsd[2671]: New printer "ET-3750_Series" added by "shawn".
Apr 13 19:09:59 zenbook cupsd[2671]: REQUEST localhost - shawn "POST /admin/ HTTP/1.1" 200 523 CUPS-Add-Modify-Printer successful-ok
Apr 13 19:10:08 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 415 Create-Printer-Subscriptions successful-ok
Apr 13 19:10:08 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:10:08 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 545 Create-Printer-Subscriptions successful-ok
Apr 13 19:10:20 zenbook cupsd[2671]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 138937 CUPS-Add-Modify-Printer successful-ok
Apr 13 19:10:20 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:20 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:20 zenbook cupsd[2671]: Registering ICC color profiles for "ET-3750_Series".
Apr 13 19:10:20 zenbook cupsd[2671]: CreateDevice failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:20 zenbook cupsd[2671]: Printer "ET-3750_Series" modified by "shawn".
Apr 13 19:10:20 zenbook cupsd[2671]: REQUEST localhost - shawn "POST /admin/ HTTP/1.1" 200 138937 CUPS-Add-Modify-Printer successful-ok
Apr 13 19:10:24 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:10:24 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 357 Create-Printer-Subscriptions successful-ok
Apr 13 19:10:24 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:10:30 zenbook cupsd[2671]: Saving printers.conf...
Apr 13 19:10:30 zenbook cupsd[2671]: Generating printcap /etc/printcap...
Apr 13 19:10:30 zenbook cupsd[2671]: Saving subscriptions.conf...
Apr 13 19:10:30 zenbook cupsd[2671]: [Client 10] Started "/nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/daemon/cups-driverd" (pid=6503, file=15)
Apr 13 19:10:30 zenbook cupsd[2671]: [cups-driverd] Read "/var/cache/cups/ppds.dat", 305 PPDs...
Apr 13 19:10:30 zenbook cupsd[2671]: [cups-driverd] No new or changed PPDs...
Apr 13 19:10:32 zenbook cupsd[2671]: [CGI] ippfind (PID 6505) stopped with status 3!
Apr 13 19:10:32 zenbook cupsd[2671]: REQUEST localhost - shawn "POST / HTTP/1.1" 200 146423 CUPS-Get-PPDs -
Apr 13 19:10:38 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:38 zenbook cupsd[2671]: CreateProfile failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:38 zenbook cupsd[2671]: Registering ICC color profiles for "ET-3750_Series".
Apr 13 19:10:38 zenbook cupsd[2671]: CreateDevice failed: org.freedesktop.DBus.Error.ServiceUnknown:The name is not activatable
Apr 13 19:10:38 zenbook cupsd[2671]: Printer "ET-3750_Series" modified by "shawn".
Apr 13 19:10:38 zenbook cupsd[2671]: REQUEST localhost - shawn "POST /admin/ HTTP/1.1" 200 252 CUPS-Add-Modify-Printer successful-ok
Apr 13 19:11:00 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 415 Create-Printer-Subscriptions successful-ok
Apr 13 19:11:00 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:11:00 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 545 Create-Printer-Subscriptions successful-ok
Apr 13 19:11:04 zenbook cupsd[2671]: [Job ???] Request file type is application/vnd.cups-pdf-banner.
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Adding start banner page "none".
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Adding end banner page "none".
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] File of type application/vnd.cups-pdf-banner queued by "shawn".
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Queued on "ET-3750_Series" by "shawn".
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Started filter /nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/filter/bannertopdf (PID 6575)
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Started filter /nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/filter/pdftopdf (PID 6576)
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Started filter /nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/filter/gstoraster (PID 6577)
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Started filter /nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/filter/epson-escpr-wrapper2 (PID 6578)
Apr 13 19:11:04 zenbook cupsd[2671]: [Job 1] Started backend /nix/store/d2jbr473zyd8w4lrig98fpsar7mgmfvn-cups-progs/lib/cups/backend/dnssd (PID 6579)
Apr 13 19:11:04 zenbook cupsd[2671]: REQUEST localhost - shawn "POST /printers/ET-3750_Series HTTP/1.1" 200 426 Print-Job successful-ok
Apr 13 19:11:04 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:11:04 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 357 Create-Printer-Subscriptions successful-ok
Apr 13 19:11:04 zenbook cupsd[2671]: REQUEST localhost - - "POST / HTTP/1.1" 200 153 Cancel-Subscription successful-ok
Apr 13 19:11:08 zenbook cupsd[2671]: Saving printers.conf...
Apr 13 19:11:08 zenbook cupsd[2671]: Generating printcap /etc/printcap...
Apr 13 19:11:08 zenbook cupsd[2671]: Saving job.cache...
Apr 13 19:11:08 zenbook cupsd[2671]: Saving subscriptions.conf...
Apr 13 19:11:38 zenbook cupsd[2671]: Saving printers.conf...
Apr 13 19:11:38 zenbook cupsd[2671]: Saving job.cache...
Apr 13 19:11:38 zenbook cupsd[2671]: Saving subscriptions.conf...
Apr 13 19:12:05 zenbook cupsd[2671]: ET-3750_Series shawn 1 [13/Apr/2025:19:12:05 +0200] total 1 - localhost Testseite - -
Apr 13 19:12:05 zenbook cupsd[2671]: [Job 1] Job completed.
Apr 13 19:12:09 zenbook cupsd[2671]: Saving printers.conf...
Apr 13 19:12:09 zenbook cupsd[2671]: Saving job.cache...
Apr 13 19:12:09 zenbook cupsd[2671]: Saving subscriptions.conf...

```

```
❯ ldd /nix/store/7z181kijcx1qz58q60kwrrwl88cc154i-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2  
        linux-vdso.so.1 (0x00007ffe835f5000)
        libpthread.so.0 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libpthread.so.0 (0x00007fb9d97da000)
        libm.so.6 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libm.so.6 (0x00007fb9d96f3000)
        libcupsimage.so.2 => /nix/store/zh4x353xh2c5irsy7cp4dn6cjkvc74az-cups-2.4.11-lib/lib/libcupsimage.so.2 (0x00007fb9d96ee000)
        libcups.so.2 => /nix/store/zh4x353xh2c5irsy7cp4dn6cjkvc74az-cups-2.4.11-lib/lib/libcups.so.2 (0x00007fb9d9661000)
        libc.so.6 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libc.so.6 (0x00007fb9d9469000)
        /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fb9d97e1000)
        libavahi-common.so.3 => /nix/store/0i0ccif6yaccrsml83wdhvih64xm8mgi-avahi-0.8/lib/libavahi-common.so.3 (0x00007fb9d9458000)
        libavahi-client.so.3 => /nix/store/0i0ccif6yaccrsml83wdhvih64xm8mgi-avahi-0.8/lib/libavahi-client.so.3 (0x00007fb9d9445000)
        libgnutls.so.30 => /nix/store/a6wl6pq6wxqgasl393qxviv1s5nf2vxa-gnutls-3.8.6/lib/libgnutls.so.30 (0x00007fb9d9219000)
        libz.so.1 => /nix/store/vpg96mfr1jw5arlqg831i69g29v0sdb3-zlib-1.3.1/lib/libz.so.1 (0x00007fb9d91fb000)
        libssp.so.0 => /nix/store/mhd0rk497xm0xnip7262xdw9bylvzh99-gcc-13.3.0-lib/lib/libssp.so.0 (0x00007fb9d91f4000)
        libdbus-1.so.3 => /nix/store/qsksjrv9d0dc5qa5l1xwdnl3c2fm68zz-dbus-1.14.10-lib/lib/libdbus-1.so.3 (0x00007fb9d919b000)
        libdl.so.2 => /nix/store/maxa3xhmxggrc5v2vc0c3pjb79hjlkp9-glibc-2.40-66/lib/libdl.so.2 (0x00007fb9d9196000)
        libp11-kit.so.0 => /nix/store/9lr3qm12iiqz1f6dm5fddvv99b4q5ljs-p11-kit-0.25.5/lib/libp11-kit.so.0 (0x00007fb9d8ff4000)
        libidn2.so.0 => /nix/store/qwjjm4j652ck9izaid7bz63s4hd5bnha-libidn2-2.3.7/lib/libidn2.so.0 (0x00007fb9d8fc3000)
        libunistring.so.5 => /nix/store/6pqgj71r0850b0cd95yxx0d52zax016i-libunistring-1.2/lib/libunistring.so.5 (0x00007fb9d8e0b000)
        libtasn1.so.6 => /nix/store/wr7w1x0x1j4qli60wm22q3bc02dga08c-libtasn1-4.20.0/lib/libtasn1.so.6 (0x00007fb9d8df5000)
        libnettle.so.8 => /nix/store/q95qgxy40rx1ifa13j8l38sx3myvkhb9-nettle-3.10/lib/libnettle.so.8 (0x00007fb9d8da0000)
        libhogweed.so.6 => /nix/store/q95qgxy40rx1ifa13j8l38sx3myvkhb9-nettle-3.10/lib/libhogweed.so.6 (0x00007fb9d8d52000)
        libgmp.so.10 => /nix/store/nn7nj7xq8gdfyxqhchphzia7i34rwb0v-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x00007fb9d8cad000)
        libsystemd.so.0 => /nix/store/wdb986q6lq8005pprm3nhgvhqp2rf1yv-systemd-minimal-256.10/lib/libsystemd.so.0 (0x00007fb9d8b95000)
        libffi.so.8 => /nix/store/r25i9ffbldgn22436psygd7ivbvs3qq8-libffi-3.4.6/lib/libffi.so.8 (0x00007fb9d8b84000)
        libcap.so.2 => /nix/store/gm53dx4mi67hldz0pqp0805bnp76lxzm-libcap-2.70-lib/lib/libcap.so.2 (0x00007fb9d8b76000)
``
