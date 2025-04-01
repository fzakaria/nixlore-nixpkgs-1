From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epson-escpr2: `File "/nix/store/...-cups-progs/lib/cups/filter/epson-escpr-wrapper2" not available: No such file or directory`
Date: Tue, 01 Apr 2025 17:02:53 +0000
Message-ID: <394969.c2770018506@nixpkgs.nixlore.dev>
In-Reply-To: <394969@nixpkgs.nixlore.dev>
References: <394969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394969#issuecomment-2770018506
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly the path that you are providing is cutted in the interesting part. 
When i am rebuilding escpr2 for 24.11 the path for the wrapper should be `/nix/store/cjkp6s6rdxia1zzarfrjvcwqys6s8fs4-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2`

Is that also the path for you?

I can print without any issues on unstable.

Syslog

```
Apr 01 18:06:29 pointalpha systemd[1]: Started CUPS Scheduler.
Apr 01 18:06:29 pointalpha cupsd[3819]: REQUEST localhost - - "POST / HTTP/1.1" 200 563 Create-Printer-Subscriptions successful-ok
Apr 01 18:06:30 pointalpha cupsd[3819]: Subscription 5040 has expired...
Apr 01 18:07:00 pointalpha cupsd[3819]: Saving printers.conf...
Apr 01 18:07:00 pointalpha cupsd[3819]: Saving subscriptions.conf...
Apr 01 18:58:40 pointalpha cupsd[3819]: REQUEST localhost - - "POST / HTTP/1.1" 200 451 Create-Printer-Subscriptions successful-ok
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job ???] Request file type is application/vnd.cups-pdf-banner.
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Adding start banner page "none".
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Adding end banner page "none".
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] File of type application/vnd.cups-pdf-banner queued by "shawn".
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Queued on "ET-3750_Series" by "shawn".
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Started filter /nix/store/6fz9qyw41vlqjkfhpbwlxw3jrqc010z0-cups-progs/lib/cups/filter/universal (PID 33526)
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Started filter /nix/store/6fz9qyw41vlqjkfhpbwlxw3jrqc010z0-cups-progs/lib/cups/filter/epson-escpr-wrapper2 (PID 33527)
Apr 01 18:58:48 pointalpha cupsd[3819]: [Job 1] Started backend /nix/store/6fz9qyw41vlqjkfhpbwlxw3jrqc010z0-cups-progs/lib/cups/backend/dnssd (PID 33528)
Apr 01 18:58:48 pointalpha cupsd[3819]: REQUEST localhost - - "POST /printers/ET-3750_Series HTTP/1.1" 200 426 Print-Job successful-ok
Apr 01 18:59:10 pointalpha cupsd[3819]: Saving printers.conf...
Apr 01 18:59:10 pointalpha cupsd[3819]: Saving job.cache...
Apr 01 18:59:10 pointalpha cupsd[3819]: Saving subscriptions.conf...
Apr 01 18:59:46 pointalpha cupsd[3819]: ET-3750_Series shawn 1 [01/Apr/2025:18:59:46 +0200] total 1 - localhost Testseite - -
Apr 01 18:59:46 pointalpha cupsd[3819]: [Job 1] Job completed.
Apr 01 18:59:50 pointalpha cupsd[3819]: Saving printers.conf...
Apr 01 18:59:50 pointalpha cupsd[3819]: Saving job.cache...
Apr 01 18:59:50 pointalpha cupsd[3819]: Saving subscriptions.conf...


❯ readlink /nix/store/6fz9qyw41vlqjkfhpbwlxw3jrqc010z0-cups-progs/lib/cups/filter/epson-escpr-wrapper2
/nix/store/xmh3az37r4lsvr2l39rnsf6j5h9pql28-epson-inkjet-printer-escpr2-1.2.28/lib/cups/filter/epson-escpr-wrapper2

```

How did you setup the driver? As you left out that info i would be interested in the part of that config. 

I am using also KDE and printing test pages from the kde printer settings for driver updates (if there is nothing on my "to be printed"-queue).
