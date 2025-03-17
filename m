From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix _ctypes build on darwin
Date: Mon, 17 Mar 2025 19:55:17 +0000
Message-ID: <390454.c2730681940@nixpkgs.nixlore.dev>
In-Reply-To: <390454@nixpkgs.nixlore.dev>
References: <390454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390454#issuecomment-2730681940
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these failures are failing in Hydra for the arch, except `nodejs-slim_18`.

For this remaining package, failures don't seem related to python ctypes:

```
[0;31m[  FAILED  ] [m40 tests, listed below:
[0;31m[  FAILED  ] [mInspectorSocketTest.ReadsAndWritesInspectorMessage
[0;31m[  FAILED  ] [mInspectorSocketTest.BufferEdgeCases
[0;31m[  FAILED  ] [mInspectorSocketTest.AcceptsRequestInSeveralWrites
[0;31m[  FAILED  ] [mInspectorSocketTest.ExtraTextBeforeRequest
[0;31m[  FAILED  ] [mInspectorSocketTest.RequestWithoutKey
[0;31m[  FAILED  ] [mInspectorSocketTest.KillsConnectionOnProtocolViolation
[0;31m[  FAILED  ] [mInspectorSocketTest.CanStopReadingFromInspector
[0;31m[  FAILED  ] [mInspectorSocketTest.CloseDoesNotNotifyReadCallback
[0;31m[  FAILED  ] [mInspectorSocketTest.CloseWorksWithoutReadEnabled
[0;31m[  FAILED  ] [mInspectorSocketTest.ReportsHttpGet
[0;31m[  FAILED  ] [mInspectorSocketTest.HandshakeCanBeCanceled
[0;31m[  FAILED  ] [mInspectorSocketTest.GetThenHandshake
[0;31m[  FAILED  ] [mInspectorSocketTest.WriteBeforeHandshake
[0;31m[  FAILED  ] [mInspectorSocketTest.CleanupSocketAfterEOF
[0;31m[  FAILED  ] [mInspectorSocketTest.EOFBeforeHandshake
[0;31m[  FAILED  ] [mInspectorSocketTest.Send1Mb
[0;31m[  FAILED  ] [mInspectorSocketTest.ErrorCleansUpTheSocket
[0;31m[  FAILED  ] [mInspectorSocketTest.NoCloseResponseFromClient
[0;31m[  FAILED  ] [mInspectorSocketTest.HostCheckedForGET
[0;31m[  FAILED  ] [mInspectorSocketTest.HostCheckedForUPGRADE
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostNegativeIPChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpOctetOutOfIntRangeChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpOctetFarOutOfIntRangeChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetStartChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetMidChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetEndChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpTooFewOctetsChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpTooManyOctetsChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetStartChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetMidChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetEndChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroStartChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroMidChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroEndChecked
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPNonRoutable
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6NonRoutable
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6NonRoutableDual
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv4InSquareBrackets
[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6InvalidAbbreviation
```
