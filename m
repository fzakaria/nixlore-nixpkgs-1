From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cairo: unable to print certain PDFs via evince
Date: Mon, 27 Jan 2025 23:24:53 +0000
Message-ID: <377437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377437
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Printing certain PDFs from evince fails with an error in the log like: "unable to find trailer dictionary while recovering damaged file".
Printing the same PDF works from Firefox.

I believe this is related to the upstream issue: https://gitlab.freedesktop.org/cairo/cairo/-/issues/870  
which is fixed by: https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/595, for which there is not yet a new release including this fix.

### Steps to reproduce

1. Open this document in Evince: https://gitlab.freedesktop.org/-/project/956/uploads/b8f3bae0f15af753e2dca2d2ee162dcf/img-with-fonts.pdf (from upstream issue)
2. Print it
3. Observe that it processes for a while then "stops" in gnome's printer management window.


### Expected behaviour

The document prints normally

### Screenshots

_No response_

### Relevant log output

```console
Jan 27 17:16:53 Byrd cupsd[2316]: [Job ???] Request file type is application/pdf.
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Adding start banner page "none".
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Adding end banner page "none".
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] File of type application/pdf queued by "mchrist".
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Queued on "HP-LaserJet-200-color-M251nw" by "mchrist".
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Started filter /nix/store/4ck5jf64vpl09aklbjszhf4384sjsv0c-cups-progs/lib/cups/filter/pdftopdf (PID 1239490)
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Started filter /nix/store/4ck5jf64vpl09aklbjszhf4384sjsv0c-cups-progs/lib/cups/filter/pdftops (PID 1239491)
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Started filter /nix/store/4ck5jf64vpl09aklbjszhf4384sjsv0c-cups-progs/lib/cups/filter/hpps (PID 1239494)
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Started backend /nix/store/4ck5jf64vpl09aklbjszhf4384sjsv0c-cups-progs/lib/cups/backend/dnssd (PID 1239495)
Jan 27 17:16:53 Byrd cupsd[2316]: REQUEST localhost - - "POST /printers/HP-LaserJet-200-color-M251nw HTTP/1.1" 200 1631 Print-Job successful-ok
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001: file is damaged
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001: can\'t find startxref
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001: Attempting to reconstruct cross-reference table
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001 (object 13 0, offset 1033): EOF after endobj
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001 (object 13 0, offset 887): stream dictionary lacks /Length key
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001 (object 13 0, offset 977): attempting to recover stream length
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] /var/spool/cups/d00021-001 (object 13 0, offset 977): recovered stream length: 17
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] loadFilename failed: /var/spool/cups/d00021-001: unable to find trailer dictionary while recovering damaged file
Jan 27 17:16:53 Byrd cupsd[2316]: [Job 21] Hint: Try setting the LogLevel to "debug" to find out more.
Jan 27 17:17:00 Byrd cupsd[2316]: HP-LaserJet-200-color-M251nw mchrist 21 [27/Jan/2025:17:17:00 -0600] total 0 - localhost img-with-fonts.pdf — Untitled - -
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] Job stopped due to filter errors; please consult the syslog file for details.
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] The following messages were recorded from 05:16:54 PM to 05:17:00 PM
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] ---- end-of-attributes-tag ----
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] Validate-Job: successful-ok (successful-ok)
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] ---- operation-attributes-tag ----
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] attributes-charset charset utf-8
Jan 27 17:17:00 Byrd cupsd[2316]: [Job 21] attributes-natural-language naturalLanguage en
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dpk2cqf8wj2qndmxh6kcfp77wkaf1rfk-nixpkgs-src`


### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/377437
