From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvino
Date: Sat, 20 Jan 2024 04:00:43 +0000
Message-ID: <282124.c1901725947@nixpkgs.nixlore.dev>
In-Reply-To: <282124@nixpkgs.nixlore.dev>
References: <282124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282124#issuecomment-1901725947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actual error below:
```
In file included from /build/source/thirdparty/ade/sources/ade/include/ade/passes/topological_sort.hpp:17,
                 from /build/source/thirdparty/ade/sources/ade/source/topological_sort.cpp:7:
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:101:10: error: 'uintptr_t' in namespace 'std' does not name a type
  101 |     std::uintptr_t m_srcGraph;
      |          ^~~~~~~~~
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:22:1: note: 'std::uintptr_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
   21 | #include "typed_metadata.hpp"
  +++ |+#include <cstdint>
   22 |
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp: In member function 'const ade::Graph& ade::ConstTypedGraph<Types>::getCGraph() const':
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:106:53: error: 'm_srcGraph' was not declared in this scope
  106 |         return *reinterpret_cast<const ade::Graph*>(m_srcGraph);
      |                                                     ^~~~~~~~~~
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp: In constructor 'ade::ConstTypedGraph<Types>::ConstTypedGraph(const ade::Graph&)':
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:122:9: error: class 'ade::ConstTypedGraph<Types>' does not have any field named 'm_srcGraph'
  122 |         m_srcGraph(reinterpret_cast<std::uintptr_t>(&graph))
      |         ^~~~~~~~~~
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:122:42: error: 'uintptr_t' in namespace 'std' does not name a type
  122 |         m_srcGraph(reinterpret_cast<std::uintptr_t>(&graph))
      |                                          ^~~~~~~~~
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:122:37: note: 'std::uintptr_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
  122 |         m_srcGraph(reinterpret_cast<std::uintptr_t>(&graph))
      |                                     ^~~
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp: In constructor 'ade::ConstTypedGraph<Types>::ConstTypedGraph(const ade::ConstTypedGraph<OtherTypes ...>&)':
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:130:9: error: class 'ade::ConstTypedGraph<Types>' does not have any field named 'm_srcGraph'
  130 |         m_srcGraph(other.m_srcGraph)
      |         ^~~~~~~~~~
[  5%] Building CXX object thirdparty/protobuf/protobuf/cmake/CMakeFiles/libprotobuf.dir/__/src/google/protobuf/map.cc.o
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp: In instantiation of 'ade::Graph& ade::TypedGraph<Types>::getGraph() const [with Types = {ade::passes::TopologicalSortData}]':
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:238:16:   required from 'ade::Graph::NodesListRange ade::TypedGraph<Types>::nodes() [with Types = {ade::passes::TopologicalSortData}; ade::Graph::NodesListRange = ade::util::Range::MapRange<ade::util::Range::IterRange<__gnu_cxx::__normal_iterator<std::shared_ptr<ade::Node>*, std::vector<std::shared_ptr<ade::Node> > > >, ade::Graph::HandleMapper>]'
/build/source/thirdparty/ade/sources/ade/source/topological_sort.cpp:39:40:   required from here
/build/source/thirdparty/ade/sources/ade/include/ade/typed_graph.hpp:167:53: error: 'const class ade::TypedGraph<ade::passes::TopologicalSortData>' has no member named 'm_srcGraph'
  167 |         return *reinterpret_cast<ade::Graph*>(this->m_srcGraph);
      |                                               ~~~~~~^~~~~~~~~~
make[2]: *** [thirdparty/ade/sources/ade/CMakeFiles/ade.dir/build.make:300: thirdparty/ade/sources/ade/CMakeFiles/ade.dir/source/topological_sort.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2208: thirdparty/ade/sources/ade/CMakeFiles/ade.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
```
probably a common gcc13 issue.
