From: "kedare" <kedare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cairo: unable to print certain PDFs via evince
Date: Tue, 16 Sep 2025 18:23:02 +0000
Message-ID: <377437.c3299869753@nixpkgs.nixlore.dev>
In-Reply-To: <377437@nixpkgs.nixlore.dev>
References: <377437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377437#issuecomment-3299869753
X-GitHub-Login: kedare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the same issues with some files, no workaround have been found ?
It looks like it may be related to a cairo update https://bbs.archlinux.org/viewtopic.php?id=299255

I tried to print : https://github.com/ryan4yin/nixos-and-flakes-book/releases/download/v0.5.6/nixos-and-flakes-book.pdf

The printer wakes up but then stop before printing

Full logs:

```
Sep 16 20:22:07 garuda cupsd[22128]: [Job ???] Request file type is application/pdf.
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] Adding start banner page "none".
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] Adding end banner page "none".
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] File of type application/pdf queued by "kedare".
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] Queued on "ESBCN1_PRT1" by "kedare".
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] Started filter /nix/store/qy5r3dvj8mvz591h146ig36x51nz94nf-cups-progs/lib/cups/filter/universal (PID 2>
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] Started backend /nix/store/qy5r3dvj8mvz591h146ig36x51nz94nf-cups-progs/lib/cups/backend/implicitclass >
Sep 16 20:22:07 garuda cupsd[22128]: REQUEST localhost - - "POST /printers/ESBCN1_PRT1 HTTP/1.1" 200 12345130 Print-Job successful-ok
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] temp file: file is damaged
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] temp file (offset 4720): xref not found
Sep 16 20:22:07 garuda cupsd[22128]: [Job 4] temp file: Attempting to reconstruct cross-reference table
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] temp file (object 19995 0, offset 12344677): EOF after endobj
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] temp file (object 19995 0, offset 12284550): stream dictionary lacks /Length key
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] temp file (object 19995 0, offset 12284689): attempting to recover stream length
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] temp file (object 19995 0, offset 12284689): recovered stream length: 59900
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] cfFilterPDFToPDF: load_file failed: temp file: unable to find trailer dictionary while recovering dama>
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] cfFilterChain: pdftopdf (PID 22348) stopped with status 1
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] universal filter failed.
Sep 16 20:22:08 garuda cupsd[22128]: [Job 4] Hint: Try setting the LogLevel to "debug" to find out more.
Sep 16 20:22:10 garuda cupsd[22128]: REQUEST localhost - - "POST /admin/ HTTP/1.1" 401 252 CUPS-Add-Modify-Printer successful-ok
Sep 16 20:22:10 garuda cupsd[22128]: Printer "ESBCN1_PRT1" modified by "root".
Sep 16 20:22:10 garuda cupsd[22128]: REQUEST localhost - root "POST /admin/ HTTP/1.1" 200 252 CUPS-Add-Modify-Printer successful-ok
Sep 16 20:22:11 garuda cupsd[22128]: [Job 4] ppdFilterLoadPPD: Last filter could not get determined, page logging by the PDF filter turned off.
Sep 16 20:22:12 garuda cupsd[22128]: ESBCN1_PRT1 kedare 4 [16/Sep/2025:20:22:12 +0200] total 0 - localhost nixos-and-flakes-book.pdf - -
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] Job stopped due to filter errors; please consult the syslog file for details.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] The following messages were recorded from 08:22:11 PM to 08:22:12 PM
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Create-Job IPP/2.0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri=\"ipps://ESBCN1-PRT1.local:443/ipp/print\"
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name=\"kedare\"
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-name=\"nixos-and-flakes-book.pdf\"
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Adding standard IPP operation/job attributes.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Create-Job #3
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-name nameWithoutLanguage nixos-and-flakes-book.pdf
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- job-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): media-col collection {media-type=stationery media-source=auto}
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): output-bin keyword face-down
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-color-mode keyword auto-monochrome
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-quality enum normal
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): sides keyword two-sided-long-edge
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-scaling keyword auto
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Get-Printer-Attributes #4
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword compression-supported,copies-supported,cup>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): update_reasons(attr=1(none), s=\"(null)\")
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): op=\' \', new_reasons=0, state_reasons=0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Get-Printer-Attributes: successful-ok-ignored-or-substituted-attributes (succe>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- unsupported-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword cups-version,job-password-encryption-suppo>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- printer-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): compression-supported 1setOf keyword none,gzip
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): copies-supported rangeOfInteger 1-999
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): document-format-supported 1setOf mimeMediaType application/octet-stream,image/>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-colors nameWithLanguage #000000[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-high-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-low-levels integer 16
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-names nameWithLanguage BK[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-types keyword toner
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): media-col-supported 1setOf keyword media-type,media-size,media-top-margin,medi>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): operations-supported 1setOf enum Print-Job,Validate-Job,Create-Job,Send-Docume>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-color-mode-supported 1setOf keyword monochrome,auto,auto-monochrome
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-scaling-supported 1setOf keyword auto,auto-fit,fill,fit,none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert octetString code=other
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert-description textWithLanguage Sleep[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-is-accepting-jobs boolean true
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-mandatory-job-attributes 1setOf keyword attributes-charset,attributes->
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state enum idle
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state-reasons keyword none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Create-Job: successful-ok (successful-ok)
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- job-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print/job-35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-id integer 35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state enum pending
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state-message textWithLanguage [en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state-reasons keyword none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Print job accepted - job ID 35.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Sending file 1 using chunking...
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Send-Document #5
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-id integer 35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): last-document boolean true
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): document-format mimeMediaType image/urf
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): compression keyword gzip
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Send-Document: successful-ok (successful-ok)
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- job-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print/job-35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-id integer 35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state enum processing
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state-message textWithLanguage [en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state-reasons 1setOf keyword job-incoming,job-printing
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] STATE: +cups-waiting-for-job-completed
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Waiting for job to complete.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Get-Printer-Attributes #6
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword compression-supported,copies-supported,cup>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): update_reasons(attr=1(none), s=\"(null)\")
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): op=\' \', new_reasons=0, state_reasons=0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Get-Printer-Attributes: successful-ok-ignored-or-substituted-attributes (succe>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- unsupported-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword cups-version,job-password-encryption-suppo>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- printer-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): compression-supported 1setOf keyword none,gzip
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): copies-supported rangeOfInteger 1-999
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): document-format-supported 1setOf mimeMediaType application/octet-stream,image/>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-colors nameWithLanguage #000000[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-high-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-low-levels integer 16
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-names nameWithLanguage BK[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-types keyword toner
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): media-col-supported 1setOf keyword media-type,media-size,media-top-margin,medi>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): operations-supported 1setOf enum Print-Job,Validate-Job,Create-Job,Send-Docume>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-color-mode-supported 1setOf keyword monochrome,auto,auto-monochrome
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-scaling-supported 1setOf keyword auto,auto-fit,fill,fit,none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert octetString code=other
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert-description textWithLanguage Sleep[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-is-accepting-jobs boolean true
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-mandatory-job-attributes 1setOf keyword attributes-charset,attributes->
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state enum idle
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state-reasons keyword none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Get-Job-Attributes #7
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-id integer 35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword job-id,job-impressions-completed,job-media>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Get-Job-Attributes: successful-ok-ignored-or-substituted-attributes (successfu>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- unsupported-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes keyword job-media-sheets-completed
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- job-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-id integer 35
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-impressions-completed integer 0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-name nameWithoutLanguage nixos-and-flakes-book.pdf
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-originating-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state enum completed
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): job-state-reasons keyword job-completed-successfully
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] PAGE: total 0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): IPP/2.0 Get-Printer-Attributes #8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-uri uri ipps://ESBCN1-PRT1.local:443/ipp/print
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requesting-user-name nameWithoutLanguage kedare
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword compression-supported,copies-supported,cup>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): update_reasons(attr=1(none), s=\"(null)\")
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): op=\' \', new_reasons=0, state_reasons=0
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Get-Printer-Attributes: successful-ok-ignored-or-substituted-attributes (succe>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- operation-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-charset charset utf-8
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): attributes-natural-language naturalLanguage en-us
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- unsupported-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): requested-attributes 1setOf keyword cups-version,job-password-encryption-suppo>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- printer-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): compression-supported 1setOf keyword none,gzip
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): copies-supported rangeOfInteger 1-999
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): document-format-supported 1setOf mimeMediaType application/octet-stream,image/>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-colors nameWithLanguage #000000[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-high-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-levels integer 100
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-low-levels integer 16
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-names nameWithLanguage BK[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): marker-types keyword toner
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): media-col-supported 1setOf keyword media-type,media-size,media-top-margin,medi>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): operations-supported 1setOf enum Print-Job,Validate-Job,Create-Job,Send-Docume>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-color-mode-supported 1setOf keyword monochrome,auto,auto-monochrome
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): print-scaling-supported 1setOf keyword auto,auto-fit,fill,fit,none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert octetString code=other
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-alert-description textWithLanguage Sleep[en]
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-is-accepting-jobs boolean true
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-mandatory-job-attributes 1setOf keyword attributes-charset,attributes->
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state enum idle
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): printer-state-reasons keyword none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): ---- end-of-attributes-tag ----
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] ATTR: auth-info-required=none
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Backend (PID 22361) exited with no errors.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterExternal (ipp): Logging (PID 22363) exited with no errors.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterChain: Backend completed with status 0.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] cfFilterChain: Backend (PID 22358) exited with no errors.
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] Closed the pipes for back and side channels
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] PID 22344 (/nix/store/qy5r3dvj8mvz591h146ig36x51nz94nf-cups-progs/lib/cups/backend/implicitclass) exit>
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] End of messages
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] printer-state=3(idle)
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] printer-state-message="cfFilterChain: Backend (PID 22358) exited with no errors."
Sep 16 20:22:12 garuda cupsd[22128]: [Job 4] printer-state-reasons=none
Sep 16 20:22:12 garuda cupsd[22128]: Updating keywords in PPD file for ESBCN1_PRT1...
Sep 16 20:22:21 garuda cupsd[22128]: Saving printers.conf...
Sep 16 20:22:21 garuda cupsd[22128]: Generating printcap /etc/printcap...
Sep 16 20:22:21 garuda cupsd[22128]: Saving job.cache...
Sep 16 20:22:21 garuda cupsd[22128]: Saving subscriptions.conf...
Sep 16 20:24:24 garuda cupsd[22128]: [Client 52] Started "/nix/store/qy5r3dvj8mvz591h146ig36x51nz94nf-cups-progs/lib/cups/cgi-bin/printers.cgi" (pi>
Sep 16 20:24:28 garuda cupsd[22128]: [Job 4] Job canceled by \"kedare\"
Sep 16 20:24:28 garuda cupsd[22128]: [Job 4] Canceled by "kedare".
Sep 16 20:24:28 garuda cupsd[22128]: REQUEST localhost - - "POST /jobs/ HTTP/1.1" 200 140 Cancel-Job successful-ok
Sep 16 20:24:30 garuda cupsd[22128]: REQUEST localhost - - "POST / HTTP/1.1" 200 154 Cancel-Subscription successful-ok
```
