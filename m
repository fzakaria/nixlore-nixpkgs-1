From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-24.11 backport] nodejs_22: 22.13.1 -> 22.14.0
Date: Wed, 12 Feb 2025 14:12:22 +0000
Message-ID: <381155.c2653827543@nixpkgs.nixlore.dev>
In-Reply-To: <381155@nixpkgs.nixlore.dev>
References: <381155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381155#issuecomment-2653827543
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 staging-next is busted with the same error I posted above: https://hydra.nixos.org/build/289352548/nixlog/1

As for 24.11, maybe it's not and it's a local issue on my side, but here's what I have:
```
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.ReadsAndWritesInspectorMessage (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.BufferEdgeCases
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.BufferEdgeCases (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.AcceptsRequestInSeveralWrites
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.AcceptsRequestInSeveralWrites (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.ExtraTextBeforeRequest
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.ExtraTextBeforeRequest (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.RequestWithoutKey
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.RequestWithoutKey (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.KillsConnectionOnProtocolViolation
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.KillsConnectionOnProtocolViolation (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.CanStopReadingFromInspector
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.CanStopReadingFromInspector (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.CloseDoesNotNotifyReadCallback
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.CloseDoesNotNotifyReadCallback (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.CloseWorksWithoutReadEnabled
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.CloseWorksWithoutReadEnabled (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.ReportsHttpGet
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.ReportsHttpGet (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HandshakeCanBeCanceled
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HandshakeCanBeCanceled (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.GetThenHandshake
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.GetThenHandshake (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.WriteBeforeHandshake
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.WriteBeforeHandshake (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.CleanupSocketAfterEOF
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.CleanupSocketAfterEOF (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.EOFBeforeHandshake
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.EOFBeforeHandshake (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.Send1Mb
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.Send1Mb (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.ErrorCleansUpTheSocket
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.ErrorCleansUpTheSocket (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.NoCloseResponseFromClient
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.NoCloseResponseFromClient (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostCheckedForGET
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostCheckedForGET (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostCheckedForUPGRADE
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostCheckedForUPGRADE (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostNegativeIPChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostNegativeIPChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpOctetOutOfIntRangeChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpOctetOutOfIntRangeChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpOctetFarOutOfIntRangeChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpOctetFarOutOfIntRangeChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpEmptyOctetStartChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetStartChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpEmptyOctetMidChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetMidChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpEmptyOctetEndChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpEmptyOctetEndChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpTooFewOctetsChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpTooFewOctetsChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpTooManyOctetsChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpTooManyOctetsChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpInvalidOctalOctetStartChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetStartChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpInvalidOctalOctetMidChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetMidChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpInvalidOctalOctetEndChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpInvalidOctalOctetEndChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpLeadingZeroStartChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroStartChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpLeadingZeroMidChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroMidChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIpLeadingZeroEndChecked
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIpLeadingZeroEndChecked (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPNonRoutable
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPNonRoutable (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPv6NonRoutable
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6NonRoutable (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPv6NonRoutableDual
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6NonRoutableDual (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPv4InSquareBrackets
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv4InSquareBrackets (0 ms)
[0;32m[ RUN      ] [mInspectorSocketTest.HostIPv6InvalidAbbreviation
../../test/cctest/test_inspector_socket.cc:361: Failure
Expected equality of these values:
  0
  uv_listen(reinterpret_cast<uv_stream_t*>(&server), 1, on_new_connection)
    Which is: -48

[-AI] async    0x106ec2578
[R--] tcp      0x106ec22a0
../../test/cctest/test_inspector_socket.cc:379: Failure
Expected equality of these values:
  0
  err
    Which is: -16

[0;31m[  FAILED  ] [mInspectorSocketTest.HostIPv6InvalidAbbreviation (0 ms)
[0;32m[----------] [m40 tests from InspectorSocketTest (3 ms total)

[0;32m[----------] [m10 tests from InspectorSocketServerTest
[0;32m[ RUN      ] [mInspectorSocketServerTest.InspectorSessions
[0;32m[       OK ] [mInspectorSocketServerTest.InspectorSessions (2 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.ServerDoesNothing
[0;32m[       OK ] [mInspectorSocketServerTest.ServerDoesNothing (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.ServerWithoutTargets
[0;32m[       OK ] [mInspectorSocketServerTest.ServerWithoutTargets (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.ServerCannotStart
[0;32m[       OK ] [mInspectorSocketServerTest.ServerCannotStart (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.StoppingServerDoesNotKillConnections
[0;32m[       OK ] [mInspectorSocketServerTest.StoppingServerDoesNotKillConnections (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.ClosingConnectionReportsDone
[0;32m[       OK ] [mInspectorSocketServerTest.ClosingConnectionReportsDone (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.ClosingSocketReportsDone
[0;32m[       OK ] [mInspectorSocketServerTest.ClosingSocketReportsDone (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.TerminatingSessionReportsDone
[0;32m[       OK ] [mInspectorSocketServerTest.TerminatingSessionReportsDone (0 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.FailsToBindToNodejsHost
[0;32m[       OK ] [mInspectorSocketServerTest.FailsToBindToNodejsHost (1 ms)
[0;32m[ RUN      ] [mInspectorSocketServerTest.BindsToIpV6
[0;32m[       OK ] [mInspectorSocketServerTest.BindsToIpV6 (0 ms)
[0;32m[----------] [m10 tests from InspectorSocketServerTest (5 ms total)

[0;32m[----------] [mGlobal test environment tear-down
[0;32m[==========] [m154 tests from 24 test suites ran. (1210 ms total)
[0;32m[  PASSED  ] [m114 tests.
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

40 FAILED TESTS
make: *** [Makefile:295: cctest] Error 1
```
So about staging, does staging build work for you? Because I get the error locally and hydra confirms it.
