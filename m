From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nodejs 20.19.0
Date: Tue, 13 May 2025 18:46:48 +0000
Message-ID: <402079.c2877601150@nixpkgs.nixlore.dev>
In-Reply-To: <402079@nixpkgs.nixlore.dev>
References: <402079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402079#issuecomment-2877601150
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that my flake is applying the patch in #400290 but the build is failing still

```
error: builder for '/nix/store/jx3bn9mkaww2f845fkpmgwhypq7h95jh-nodejs-20.19.0.drv' failed with exit code 2;
       last 25 log lines:
       > [  FAILED  ] InspectorSocketTest.HostCheckedForGET
       > [  FAILED  ] InspectorSocketTest.HostCheckedForUPGRADE
       > [  FAILED  ] InspectorSocketTest.HostIPChecked
       > [  FAILED  ] InspectorSocketTest.HostNegativeIPChecked
       > [  FAILED  ] InspectorSocketTest.HostIpOctetOutOfIntRangeChecked
       > [  FAILED  ] InspectorSocketTest.HostIpOctetFarOutOfIntRangeChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpEmptyOctetEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIpTooFewOctetsChecked
       > [  FAILED  ] InspectorSocketTest.HostIpTooManyOctetsChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpInvalidOctalOctetEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroStartChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroMidChecked
       > [  FAILED  ] InspectorSocketTest.HostIpLeadingZeroEndChecked
       > [  FAILED  ] InspectorSocketTest.HostIPNonRoutable
       > [  FAILED  ] InspectorSocketTest.HostIPv6NonRoutable
       > [  FAILED  ] InspectorSocketTest.HostIPv6NonRoutableDual
       > [  FAILED  ] InspectorSocketTest.HostIPv4InSquareBrackets
       > [  FAILED  ] InspectorSocketTest.HostIPv6InvalidAbbreviation
       >
       > 40 FAILED TESTS
       > make: *** [Makefile:295: cctest] Error 1
       For full logs, run:
         nix log /nix/store/jx3bn9mkaww2f845fkpmgwhypq7h95jh-nodejs-20.19.0.drv
```

Full build log is in [this Gist](https://gist.github.com/kalbasit/3cb0768135fd06806b7ce742c6689eeb). You may have to open the log file in raw format to see all of it. Notice towards the top, the patch `https://github.com/nodejs/node/commit/33f6e1ea296cd20366ab94e666b03899a081af94.patch?full_index=1` gets applied.
