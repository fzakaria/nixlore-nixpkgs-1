From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onnxruntime: 1.15.1 -> 1.16.3
Date: Fri, 02 Feb 2024 15:28:45 +0000
Message-ID: <285821.c1924102708@nixpkgs.nixlore.dev>
In-Reply-To: <285821@nixpkgs.nixlore.dev>
References: <285821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285821#issuecomment-1924102708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some more detailed logs of the failing tests:

- `onnxruntime:GraphTransformationTests`
```
2024-02-02 15:21:40.599033015 [W:onnxruntime:GraphTransformationTests, graph.cc:108 MergeShapeInfo] Error merging shape info for output. 'node' source:{-1} target:{2,3,3,3}. Falling>
/build/source/onnxruntime/test/optimizer/graph_transform_test.cc:6366: Failure
Value of: _tmp_status.IsOK()
  Actual: false
Expected: true
[ONNXRuntimeError] : 1 : FAIL : CountOpsInGraph(graph)["Gather"] == 0 is evaluated to false
[  FAILED  ] GraphTransformationTests.GatherToSplitFusion_NoSqueeze (0 ms)
```

- `TransposeOpTest.PermRankDoesNotMatchTensorRank`
```
[ RUN      ] TransposeOpTest.PermRankDoesNotMatchTensorRank
/build/source/onnxruntime/test/providers/op_tester.cc:94: Failure
Value of: status.ErrorMessage()
Expected: has substring "Node:node1 Output:Y [ShapeInferenceError] Mismatch between number of source and target dimensions. Source=3 Target=4"
  Actual: "Node:node1 Output:Y [ShapeInferenceError] Mismatch between number of inferred and declared dimensions. inferred=3 declared=4"
[  FAILED  ] TransposeOpTest.PermRankDoesNotMatchTensorRank (0 ms)
```

- `TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip0_Empty_Dim2`
```
[ RUN      ] TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip0_Empty_Dim2
/build/source/onnxruntime/test/providers/op_tester.cc:94: Failure
Value of: status.ErrorMessage()
Expected: has substring "Mismatch between number of source and target dimensions. Source=2 Target=1"
  Actual: "Node:node1 Output:Y [ShapeInferenceError] Mismatch between number of inferred and declared dimensions. inferred=2 declared=1"
[  FAILED  ] TfIdfVectorizerTest.Int32_TF_onlyBigrams_Skip0_Empty_Dim2 (0 ms)
```

- `ConvTest.Conv2D_Invalid_Input_Shape`
```
[ RUN      ] ConvTest.Conv2D_Invalid_Input_Shape
/build/source/onnxruntime/test/providers/op_tester.cc:94: Failure
Value of: status.ErrorMessage()
Expected: has substring "Node:node1 Output:Y [ShapeInferenceError] Can't merge shape info. Both source and target dimension have values but they differ. Source=1 Target=2 Dimension=>
  Actual: "Node:node1 Output:Y [ShapeInferenceError] Can't merge shape info. Both inferred and declared dimension have values but they differ. Inferred=1 Declared=2 Dimension=0"
[  FAILED  ] ConvTest.Conv2D_Invalid_Input_Shape (0 ms)
```
